// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../libraries/LibStorage.sol";

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import "../libraries/Types.sol";
import "../libraries/LibGameUtils.sol";
import "../libraries/LibGameEvents.sol";
import "../libraries/LibGameActions.sol";

import "../libraries/beasts/BeastLib.sol";

import "../libraries/loot/LootLib.sol";

import "../libraries/market/MarketLib.sol";

import "../libraries/obstacles/ObstacleLib.sol";

import "../libraries/adventurer/Stats.sol";
import "../libraries/adventurer/Equipment.sol";
import "../libraries/adventurer/Bag.sol";
import "../libraries/adventurer/Bag.sol";
import "../libraries/adventurer/Item.sol";
import "../libraries/adventurer/Adventurer.sol";

import "../libraries/game/IGameEvents.sol";
import "../libraries/game/IGameErrors.sol";
import "../libraries/game/GameConstants.sol";
import {IGameERC721} from "../libraries/game/GameERC721.sol";

import "./IGameFacet.sol";

contract GameFacet is WithStorage, IGameFacet {
    using SafeERC20 for IERC20;

    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

    // ------------------------------------------ //
    // ------------ Impl ------------------------ //
    // ------------------------------------------ //

    /// New Game
    /// @notice Creates a new game of Loot Survivor
    /// @dev Starts a new game of Loot Survivor with the provided weapon and name.
    /// @param clientRewardAddress Address where client rewards should be sent.
    /// @param weapon A uint8 representing the weapon to start the game with. Valid options are: {wand: 12, book: 17, short sword: 46, club: 76}
    /// @param name A string value representing the player's name.
    /// @param delayReveal Whether the game should wait to reveal starting stats till after starter beast is defeated
    /// @return A uint256 representing the adventurer id.
    function newGame(
        address clientRewardAddress,
        uint8 weapon,
        bytes32 name,
        bool delayReveal
    ) external returns (uint256) {
        // assert game terminal time has not been reached
        LibGameUtils._assertTerminalTimeNotReached();

        // assert provided weapon
        LibGameUtils._assertValidStarterWeapon(weapon);

        // don't process payment distributions on Katana
        uint256 chainId = block.chainid;
        if (LibGameUtils._networkSupportsVRF()) {
            // process payment for game and distribute rewards
            _processPaymentAndDistributeRewards(clientRewardAddress);

            // Pay Pragma $1 in ETH for VRF services for the game
            _payForVRF();
        }

        // start the game
        return _startGame(weapon, name, delayReveal);
    }

    /// Equip Function
    /// @notice Allows an adventurer to equip items from their bag
    /// @dev Calling this during battle will result in a beast counter-attack
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items A uint8 array representing the item IDs to equip.
    function equip(uint256 adventurerId, uint8[] memory items) external {
        // load player assets
        (Types.Adventurer memory adventurer, uint64 levelSeed, Types.Bag memory bag) = LibGameUtils._loadPlayerAssets(adventurerId);

        // assert action is valid
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(adventurer);
        if (items.length == 0) revert IGameErrors.NoItemsError();
        if (items.length > 8) revert IGameErrors.TooManyItemsError();
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // equip items and record the unequipped items for event
        uint8[] memory unequippedItems = LibGameActions._equipItems(adventurer, bag, adventurerId, items, false);

        LibGameEvents._eventEquippedItems(adventurer, adventurerId, bag, items, unequippedItems);

        // if the adventurer is equipping an item during battle, the beast will counter attack
        if (adventurer.inBattle()) {
            // generate xp based randomness seeds
            (
                uint32 beastSeed,
                ,
                uint16 beastHealthRnd,
                uint16 beastLevelRnd,
                uint8 beastSpecials1Rnd,
                uint8 beastSpecials2Rnd,
                ,
            ) = AdventurerLib.getRandomness(
                adventurer.xp,
                levelSeed
            );

            // get beast based on entropy seeds
            Types.Beast memory beast = AdventurerLib.getBeast(
                adventurer.getLevel(),
                adventurer.equipment.weapon.id,
                beastSeed,
                beastHealthRnd,
                beastLevelRnd,
                beastSpecials1Rnd,
                beastSpecials2Rnd
            );

            // get randomness for combat
            (,,uint8 beastCritHitRnd, uint8 attackLocationRnd) = AdventurerLib.getBattleRandomness(
                adventurer.xp,
                adventurer.battleActionCount,
                levelSeed
            );

            // increment battle action count (ensures each battle action has unique randomness)
            adventurer.incrementBattleActionCount();

            // process beast attack
            IGameEvents.BattleDetails memory beastBattleDetails = LibGameActions._beastAttack(
                adventurer,
                adventurerId,
                beast,
                beastSeed,
                beastCritHitRnd,
                attackLocationRnd,
                false
            );

            // emit attacked by beast event
            LibGameEvents._eventAttackedByBeast(adventurer, adventurerId, beastBattleDetails);

            // if adventurer died from counter attack, process death
            if (adventurer.health == 0) {
                LibGameActions._processAdventurerDeath(adventurer, adventurerId, beast.id, 0, false);
            }
        }

        // save adventurer
        LibGameUtils._saveAdventurer(adventurer, adventurerId);

        // if the bag was mutated, pack and save it
        if (bag.mutated) {
            LibGameUtils._saveBag(adventurerId, bag);
        }
    }

    /// Drop Function
    /// @notice Allows an adventurer to drop equipped items or items from their bag
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items A uint8 Array representing the IDs of the items to drop.
    function drop(uint256 adventurerId, uint8[] memory items) external {
        // load player assets
        (Types.Adventurer memory adventurer, , Types.Bag memory bag) = LibGameUtils._loadPlayerAssets(adventurerId);

        // assert action is valid (ownership of item is handled in internal function when we iterate over items)
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(adventurer);
        if (items.length == 0) revert IGameErrors.NoItemsError();
        LibGameUtils._assertCantDropDuringStarterBeast(adventurer);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // drop items
        _drop(adventurer, bag, adventurerId, items);

        // emit dropped items event
        LibGameEvents._eventDroppedItems(adventurer, adventurerId, bag, items);

        // if the adventurer was mutated, save it
        if (adventurer.mutated) {
            LibGameUtils._saveAdventurer(adventurer, adventurerId);
        }

        // if the bag was mutated, save it
        if (bag.mutated) {
            LibGameUtils._saveBag(adventurerId, bag);
        }
    }

    /// Update Cost to Play
    /// @notice Updates the cost to play the game based on the current price of LORDS.
    /// @dev This function fetches the current price of LORDS from the oracle and recalculates the cost to play the game.
    /// @return The new cost to play the game in uint128.
    function updateCostToPlay() external returns (uint128) {
        uint256 previousPrice = gs().costToPlay;
        address oracleAddress = gs().oracleAddress;
        // TODO: Change this one, it's wrong
        uint256 lordsPrice = getAssetPriceMedian(oracleAddress, keccak256(abi.encodePacked(GameConstants.PRAGMA_LORDS_KEY)));

        // target price is the target price in cents * 10^8 because pragma uses 8 decimals for LORDS price
        uint256 targetPrice = GameConstants.TARGET_PRICE_USD_CENTS * 1e8;

        // new price is the target price (in cents) divided by the current lords price (in cents)
        uint128 newPrice = uint128((targetPrice / (lordsPrice * 100)) * 1e18);

        gs().costToPlay = newPrice;
        emit IGameEvents.PriceChangeEvent(previousPrice, newPrice, lordsPrice, msg.sender);

        return newPrice;
    }

    /// Update Adventurer Name
    /// @notice Allows an adventurer to update their name.
    /// @param adventurerId A adventurerId representing the unique ID of the adventurer.
    /// @param name A string representing the new name of the adventurer.
    function updateAdventurerName(uint256 adventurerId, bytes32 name) external {
        // verify caller owns adventurer
        LibGameUtils._assertOwnership(adventurerId);

        // load adventurer (save gas by not loading boosts)
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);

        // no name changes for dead or expired adventurers
        LibGameUtils._assertNotDead(adventurer);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // emit updated name event
        gs().adventurerName[adventurerId] = name;

        // emit updated name event
        emit IGameEvents.UpdatedAdventurerName(adventurerId, name);
    }

    /// Set Adventurer Obituary
    /// @notice Allows an adventurer to set their obituary.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param obituary A ByteArray representing the obituary of the adventurer.
    function setAdventurerObituary(uint256 adventurerId, bytes32 obituary) external {
        // assert caller owners adventurer
        LibGameUtils._assertOwnership(adventurerId);

        // asset adventurer is dead
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);
        LibGameUtils._assertIsDead(adventurer);

        // assert obituary has not already been set
        if (gs().adventurerObituary[adventurerId].length > 0) revert IGameErrors.ObituaryAlreadySetError();

        // assert OBITUARY_EXPIRY_DAYS have not passed since adventurer's death
        uint64 deathDate = LibGameUtils._loadAdventurerMetadata(adventurerId).deathDate;
        uint64 expiryDate = deathDate + (GameConstants.OBITUARY_EXPIRY_DAYS * GameConstants.SECONDS_IN_DAY);
        if (expiryDate <= block.timestamp) revert IGameErrors.ObituaryWindowClosedError();

        // set adventurer obituary
        gs().adventurerObituary[adventurerId] = obituary;

        // emit obituary set event
        emit IGameEvents.SetAdventurerObituary(adventurerId, obituary);
    }

    /// Slay Expired Adventurers
    /// @notice Slay all expired adventurers.
    /// @dev This function is called daily to slay all expired adventurers.
    function slayExpiredAdventurers(uint256[] memory adventurerIds) external {
        for (uint256 index = 0; index < adventurerIds.length; index++) {
            uint256 adventurerId = adventurerIds[index];
            _slayExpiredAdventurer(adventurerId);
        }
    }

    // ------------------------------------------ //
    // ------------ View Functions -------------- //
    // ------------------------------------------ //

    function getAdventurer(uint256 adventurerId) external override view returns (Types.Adventurer memory) {
        return LibGameUtils._loadAdventurer(adventurerId);
    }

    function getAdventurerName(uint256 adventurerId) external override view returns (bytes32) {
        return gs().adventurerName[adventurerId];
    }

    function getAdventurerObituary(uint256 adventurerId) external override view returns (bytes32) {
        return gs().adventurerObituary[adventurerId];
    }

    function getItemSpecials(uint256 adventurerId) external override view returns (Types.ItemSpecial[] memory) {
        Types.ItemSpecial[] memory itemSpecials = new Types.ItemSpecial[](101);
        uint16 specialsSeed = LibGameUtils._loadAdventurerMetadata(adventurerId).itemSpecialsSeed;

        // assert specials seed is not 0
        if (specialsSeed == 0) revert IGameErrors.ItemSpecialsUnavailableError();

        // TODO: Use constants here?
        for (uint8 itemId = 1; itemId <= 101; itemId++) {
            Types.SpecialPowers memory specialPower = Types.SpecialPowers({
                special1: LootLib.getSuffix(itemId, specialsSeed),
                special2: LootLib.getPrefix1(itemId, specialsSeed),
                special3: LootLib.getPrefix2(itemId, specialsSeed)
            });

            itemSpecials[itemId - 1] = Types.ItemSpecial({
                itemId: itemId,
                specialPower: specialPower
            });
        }

        return itemSpecials;
    }

    function getAdventurerNoBoosts(uint256 adventurerId) external override view returns (Types.Adventurer memory) {
        return LibGameUtils._loadAdventurerNoBoosts(adventurerId);
    }

    function getAdventurerMeta(uint256 adventurerId) external override view returns (Types.AdventurerMetadata memory) {
        return LibGameUtils._loadAdventurerMetadata(adventurerId);
    }

    function getBag(uint256 adventurerId) external override view returns (Types.Bag memory) {
        return LibGameUtils._loadBag(adventurerId);
    }

    function getMarket(uint256 adventurerId) external override view returns (uint8[] memory) {
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurer(adventurerId);
        return LibGameUtils._getMarket(adventurerId, adventurer.statUpgradesAvailable);
    }

    function getPotionPrice(uint256 adventurerId) external override view returns (uint16) {
        return _getPotionPrice(adventurerId);
    }

    function getItemPrice(uint256 adventurerId, uint8 itemId) external override view returns (uint16) {
        return _getItemPrice(adventurerId, itemId);
    }

    function getAttackingBeast(uint256 adventurerId) external override view returns (Types.Beast memory) {
        return _getAttackingBeast(adventurerId);
    }

    function getDaoAddress() external override view returns (address) {
        return gs().dao;
    }

    function getLordsAddress() external override view returns (address) {
        return gs().lords;
    }

    function getPgAddress() external override view returns (address) {
        return gs().pgAddress;
    }

    function getLeaderboard() external override view returns (Types.Leaderboard memory) {
        return gs().leaderboard;
    }

    function getGameCount() external override view returns (uint256) {
        return gs().gameCount;
    }

    function obstacleCriticalHitChance(uint256 adventurerId) external override view returns (uint8) {
        Types.Adventurer memory adventurer = gs().adventurers[adventurerId];
        return AdventurerLib.getDynamicCriticalHitChance(adventurer.getLevel());
    }

    function beastCriticalHitChance(uint256 adventurerId, bool isAmbush) external override view returns (uint8) {
        Types.Adventurer memory adventurer = gs().adventurers[adventurerId];
        return BeastLib.getCriticalHitChance(adventurer.getLevel(), isAmbush);
    }

    function getCostToPlay() external override view returns (uint128) {
        return _getCostToPlay();
    }

    // ------------------------------------------ //
    // ------------ Internal Functions ---------- //
    // ------------------------------------------ //

    /// Slay Expired Adventurers (internal)
    /// @notice Slay all expired adventurers.
    /// @dev This function is called daily to slay all expired adventurers.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _slayExpiredAdventurer(uint256 adventurerId) internal {
        // unpack adventurer from storage (no need for stat boosts)
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);

        // assert adventurer is not already dead
        LibGameUtils._assertNotDead(adventurer);

        // assert adventurer is expired
        if (!LibGameUtils._isExpired(adventurerId)) revert IGameErrors.AdventurerNotExpiredError();

        // slay adventurer by setting health to 0
        adventurer.health = 0;

        // handle adventurer death
        LibGameActions._processAdventurerDeath(adventurer, adventurerId, 0, 0, true);

        // save adventurer (gg)
        LibGameUtils._saveAdventurerNoBoosts(adventurer, adventurerId);
    }

    /// Get Asset Price Median
    /// @notice Retrieves the median price of an asset from the Pragma Oracle.
    /// @dev This function fetches the median price of an asset from the Pragma Oracle.
    /// @param oracleAddress A ContractAddress representing the address of the Pragma Oracle.
    /// @param asset A DataType representing the asset to retrieve the price for.
    /// @return A uint128 representing the median price of the asset.
    function getAssetPriceMedian(address oracleAddress, bytes32 asset) internal pure returns (uint128) {
        // TODO: Implement oracle here
        uint128 price = 1;
        if (price <= 0) revert IGameErrors.PriceFetchingError();
        return price;
    }

    function _lordsDispatcher() internal view returns (IERC20) {
        return IERC20(gs().lords);
    }

    function _calculatePayout(uint256 bp, uint128 price) internal pure returns (uint256) {
        return (bp * uint256(price)) / 1000;
    }

    function _getCostToPlay() internal view returns (uint128) {
        return gs().costToPlay;
    }

    /// Get Reward Distribution
    /// @notice Retrieves the reward distribution for the game and emits an event.
    /// @dev This function calculates the reward distribution based on the cost to play and the game count.
    /// @return Rewards The reward distribution for the game.
    function _getRewardDistribution() internal view returns (Rewards memory) {
        uint128 costToPlay = gs().costToPlay;

        // Alternate contract reward between PG and Biblo for each game
        // @dev this reduces total erc20 transfers per game
        uint256 gameCount = gs().gameCount;
        uint256 r = gameCount % 2;
        if (r == 1) {
            return Rewards({
                BIBLIO: _calculatePayout(REWARD_DISTRIBUTION.CREATOR_BP, costToPlay),
                PG: 0,
                CLIENT_PROVIDER: _calculatePayout(REWARD_DISTRIBUTION.CLIENT_PROVIDER_BP, costToPlay),
                FIRST_PLACE: _calculatePayout(REWARD_DISTRIBUTION.FIRST_PLACE_BP, costToPlay),
                SECOND_PLACE: _calculatePayout(REWARD_DISTRIBUTION.SECOND_PLACE_BP, costToPlay),
                THIRD_PLACE: _calculatePayout(REWARD_DISTRIBUTION.THIRD_PLACE_BP, costToPlay)
            });
        } else {
            return Rewards({
                BIBLIO: 0,
                PG: _calculatePayout(REWARD_DISTRIBUTION.CREATOR_BP, costToPlay),
                CLIENT_PROVIDER: _calculatePayout(REWARD_DISTRIBUTION.CLIENT_PROVIDER_BP, costToPlay),
                FIRST_PLACE: _calculatePayout(REWARD_DISTRIBUTION.FIRST_PLACE_BP, costToPlay),
                SECOND_PLACE: _calculatePayout(REWARD_DISTRIBUTION.SECOND_PLACE_BP, costToPlay),
                THIRD_PLACE: _calculatePayout(REWARD_DISTRIBUTION.THIRD_PLACE_BP, costToPlay)
            });
        }
    }

    /// Pay for VRF
    /// @notice Pays for VRF and emits an event.
    /// @dev This function transfers $1 worth of ETH from the caller to the game contract to cover VRF premiums and gas for callbacks.
    function _payForVRF() internal {
        IERC20 ethDispatcher = IERC20(gs().ethAddress);
        uint128 oneDollarWei = LibGameUtils._dollarToWei(GameConstants.VRF_COST_PER_GAME);

        // transfer $1 worth of ETH from user to game contract to cover VRF premiums and gas for callbacks
        ethDispatcher.safeTransferFrom(msg.sender, address(this), oneDollarWei);
    }

    /// Process Payment and Distribute Rewards
    /// @notice Processes the payment and distributes the rewards to the appropriate addresses.
    /// @dev This function is called when the payment is processed and the rewards are distributed.
    /// @param clientAddress A ContractAddress representing the address of the client.
    function _processPaymentAndDistributeRewards(address clientAddress) internal {
        Rewards memory rewards = _getRewardDistribution();

        address caller = msg.sender;
        address daoAddress = gs().dao;
        address pgAddress = gs().pgAddress;
        address firstPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.first.adventurerId);
        address secondPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.second.adventurerId);
        address thirdPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.third.adventurerId);

        // wait until we have three decent scores before rewarding top scores
        // this removes incentive to quickly play and die with bots
        if (gs().leaderboard.third.xp < GameConstants.MINIMUM_SCORE_FOR_PAYOUTS) {
            // pay out to the top scores on the game previous contract
            firstPlaceAddress = gs().pgAddress;
            secondPlaceAddress = gs().dao;
            thirdPlaceAddress = gs().dao;
            gs().leaderboard.first.adventurerId = 0;
            gs().leaderboard.second.adventurerId = 0;
            gs().leaderboard.third.adventurerId = 0;
        }

        if (rewards.BIBLIO != 0) {
            _lordsDispatcher().safeTransferFrom(caller, daoAddress, rewards.BIBLIO);
        } else {
            _lordsDispatcher().safeTransferFrom(caller, pgAddress, rewards.PG);
        }

        _lordsDispatcher().safeTransferFrom(caller, clientAddress, rewards.CLIENT_PROVIDER);
        _lordsDispatcher().safeTransferFrom(caller, firstPlaceAddress, rewards.FIRST_PLACE);
        _lordsDispatcher().safeTransferFrom(caller, secondPlaceAddress, rewards.SECOND_PLACE);
        _lordsDispatcher().safeTransferFrom(caller, thirdPlaceAddress, rewards.THIRD_PLACE);

        LibGameEvents._eventRewardDistribution(
            IGameEvents.PlayerReward({
                adventurerId: gs().leaderboard.first.adventurerId,
                rank: 1,
                amount: rewards.FIRST_PLACE,
                playerAddress: firstPlaceAddress
            }),
            IGameEvents.PlayerReward({
                adventurerId: gs().leaderboard.second.adventurerId,
                rank: 2,
                amount: rewards.SECOND_PLACE,
                playerAddress: secondPlaceAddress
            }),
            IGameEvents.PlayerReward({
                adventurerId: gs().leaderboard.third.adventurerId,
                rank: 3,
                amount: rewards.THIRD_PLACE,
                playerAddress: thirdPlaceAddress
            }),
            IGameEvents.ClientReward({
                amount: rewards.CLIENT_PROVIDER,
                clientAddress: clientAddress
            }),
            rewards.BIBLIO,
            rewards.PG
        );
    }

    /// Start Game
    /// @notice Starts a new game and emits an event.
    /// @dev This function is called when a new game is started.
    /// @param weapon A uint8 representing the weapon for the adventurer.
    /// @param name A bytes32 representing the name of the adventurer.
    /// @return A uint256 representing the adventurer id.
    function _startGame(
        uint8 weapon,
        bytes32 name,
        bool delayStatReveal
    ) internal returns (uint256) {
        // increment adventurer id (first adventurer is id 1)
        uint256 adventurerId = gs().gameCount + 1;

        // generate a new adventurer using the provided started weapon
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(weapon);

        // create meta data for the adventurer
        Types.AdventurerMetadata memory adventurerMeta = AdventurerMetadataLib.newAdventurer(
            uint64(block.timestamp),
            delayStatReveal
        );

        IGameEvents.BattleDetails memory beastBattleDetails = _starterBeastAmbush(
            adventurer,
            adventurerId,
            weapon
        );

        // if we're not running on Katana, request randomness from VRF as soon as game starts
        uint256 chainId = block.chainid;
        if (!delayStatReveal && LibGameUtils._networkSupportsVRF()) {
            LibGameActions._requestRandomness(uint64(adventurerId), adventurerId, 0);
        }

        // increment the adventurer id counter
        gs().gameCount = adventurerId;

        gs().erc721.mint(msg.sender, adventurerId);

        // emit events
        LibGameEvents._eventStartGame(
            adventurer,
            adventurerId,
            adventurerMeta,
            name
        );
        LibGameEvents._eventAmbushedByBeast(
            adventurer,
            adventurerId,
            beastBattleDetails
        );

        // save adventurer details
        LibGameUtils._saveAdventurerName(adventurerId, name);
        LibGameUtils._saveAdventurerMetadata(adventurerId, adventurerMeta);
        LibGameUtils._saveAdventurerNoBoosts(adventurer, adventurerId);

        // return the adventurer id
        return adventurerId;
    }

    /// Starter Beast Ambush
    /// @notice Simulates a beast ambush for the adventurer and returns the battle details.
    /// @dev This function simulates a beast ambush for the adventurer and returns the battle details.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param startingWeapon A uint8 representing the starting weapon for the adventurer.
    /// @return BattleDetails The battle details for the ambush.
    function _starterBeastAmbush(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 startingWeapon
    ) internal pure returns (IGameEvents.BattleDetails memory) {
        uint32 beastSeed = uint32(adventurerId % AdventurerConstants.TWO_POW_32);

        // generate starter beast which will have weak armor against the adventurers starter weapon
        Types.Beast memory starterBeast = BeastLib.getStarterBeast(
            LootLib.getType(startingWeapon), beastSeed
        );

        // spoof a beast ambush by deducting health from the adventurer
        adventurer.decreaseHealth(GameConstants.STARTER_BEAST_ATTACK_DAMAGE);

        // return battle details
        return IGameEvents.BattleDetails({
            seed: beastSeed,
            id: starterBeast.id,
            beastSpecs: starterBeast.combatSpec,
            damage: GameConstants.STARTER_BEAST_ATTACK_DAMAGE,
            criticalHit: false,
            location: 2
        });
    }

    function _aliveNoBeastNoUpgrades(Types.Adventurer memory self) internal pure returns (bool) {
        return self.health != 0 && self.beastHealth == 0 && self.statUpgradesAvailable == 0;
    }

    /// Drop Items
    /// @notice Drops multiple items from the adventurer's possessions, either from equipment or bag.
    /// @dev This function is called when items are dropped from the adventurer's possessions.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items An array of uint8 representing the items to be dropped.
    function _drop(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        uint256 adventurerId,
        uint8[] memory items
    ) internal view {
        // for each item
        for (uint256 index = 0; index < items.length; index++) {
            // get and drop item
            uint8 itemId = items[index];

            if (adventurer.equipment.isEquipped(itemId)) {
                Types.Item memory item = adventurer.equipment.getItem(itemId);

                // if the item was providing a stat boosts, remove it
                if (item.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
                    LibGameUtils._removeItemStatBoost(adventurer, adventurerId, item);
                }

                adventurer.equipment.drop(itemId);
                adventurer.mutated = true;
            } else {
                (bool itemInBag,) = bag.contains(itemId);
                if (itemInBag) {
                    bag.removeItem(itemId);
                } else {
                    revert IGameErrors.ItemNotOwnedByAdventurerError();
                }
            }
        }
    }

    // ------------------------------------------ //
    // ------------ Helper Functions ------------ //
    // ------------------------------------------ //

    function _getPotionPrice(uint256 adventurerId) internal view returns (uint16) {
        return LibGameUtils._loadAdventurer(adventurerId).charismaAdjustedPotionPrice();
    }

    function _getItemPrice(uint256 adventurerId, uint8 itemId) internal view returns (uint16) {
        uint16 baseItemPrice = MarketLib.getPrice(LootLib.getTier(itemId));
        return AdventurerLib.charismaAdjustedItemPrice(LibGameUtils._loadAdventurer(adventurerId).stats, baseItemPrice);
    }

    function _getAttackingBeast(uint256 adventurerId) internal view returns (Types.Beast memory) {
        // get adventurer
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);

        // assert adventurer is in battle
        if (adventurer.beastHealth == 0) revert IGameErrors.NotInBattleError();

        if (adventurer.getLevel() > 1) {
            // get adventurer entropy
            uint64 levelSeed = LibGameUtils._getLevelSeed(adventurerId);

            // generate xp based randomness seeds
            (
                uint32 beastSeed,
                ,
                uint16 beastHealthRnd,
                uint16 beastLevelRnd,
                uint8 beastSpecials1Rnd,
                uint8 beastSpecials2Rnd,
                ,

            ) = AdventurerLib.getRandomness(adventurer.xp, levelSeed);

            // get beast based on entropy seeds
            return AdventurerLib.getBeast(
                adventurer.getLevel(),
                adventurer.equipment.weapon.id,
                beastSeed,
                beastHealthRnd,
                beastLevelRnd,
                beastSpecials1Rnd,
                beastSpecials2Rnd
            );
        } else {
            uint32 beastSeed = uint32(adventurerId % AdventurerConstants.TWO_POW_32);
            // generate starter beast which will have weak armor against the adventurers starter weapon
            return BeastLib.getStarterBeast(LootLib.getType(adventurer.equipment.weapon.id), beastSeed);
        }
    }

    /// Get VRF Max Callback Fee
    /// @notice Gets the maximum VRF callback fee based on the chain ID.
    /// @dev This function is called when the maximum VRF callback fee is needed.
    /// @return A uint128 representing the maximum VRF callback fee.
    function getVrfMaxCallbackFee() internal view returns (uint128) {
        if (block.chainid == GameConstants.MAINNET_CHAIN_ID) {
            return LibGameUtils._dollarToWei(GameConstants.VRF_MAX_CALLBACK_MAINNET);
        } else if (block.chainid == GameConstants.SEPOLIA_CHAIN_ID) {
            return LibGameUtils._dollarToWei(GameConstants.VRF_MAX_CALLBACK_TESTNET);
        } else {
            revert IGameErrors.VRFIsNotSupportedError();
        }
    }
}