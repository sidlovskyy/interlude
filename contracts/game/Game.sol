// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import "../combat/CombatTypes.sol";

import "../beasts/BeastTypes.sol";
import "../beasts/BeastLib.sol";

import "../loot/LootLib.sol";

import "../market/MarketLib.sol";

import "../obstacles/ObstacleTypes.sol";
import "../obstacles/ObstacleLib.sol";

import "../adventurer/constants/DiscoveryConstants.sol";
import "../adventurer/Stats.sol";
import "../adventurer/Equipment.sol";
import "../adventurer/Bag.sol";
import "../adventurer/Bag.sol";
import "../adventurer/Leaderboard.sol";
import "../adventurer/Item.sol";
import "../adventurer/Adventurer.sol";

import "./IGame.sol";
import "./IGameEvents.sol";
import "./IGameErrors.sol";
import "./GameConstants.sol";
import {IGameERC721} from "./GameERC721.sol";

contract Game is IGame {
    using SafeERC20 for IERC20;

    using BeastLib for Beast;
    using StatsLib for StatsLib.Stats;
    using EquipmentLib for EquipmentLib.Equipment;
    using ItemLib for ItemLib.Item;
    using BagLib for BagLib.Bag;
    using AdventurerLib for AdventurerLib.Adventurer;
    using ObstacleLib for Obstacle;

    mapping(uint256 => AdventurerLib.Adventurer) private _adventurers;
    mapping(uint256 => AdventurerMetadata) private _adventurerMeta;
    mapping(uint256 => bytes32) private _adventurerName;
    mapping(uint256 => bytes32) private _adventurerObituary;
    mapping(uint256 => BagLib.Bag) private _bags;
    address private _collectibleBeasts;
    address private _dao;
    address private _pgAddress;
    uint256 private _gameCount;
    uint64 private _genesisBlock;
    uint64 private _genesisTimestamp;
    Leaderboard private _leaderboard;
    address private _lords;
    address private _ethAddress;
    uint128 private _costToPlay;
    uint64 private _terminalTimestamp;
    address private _randomnessContractAddress;
    address private _oracleAddress;
    address private _defaultRenderer;
    mapping(uint256 => address) private _customRenderer;
    mapping(uint256 => uint128) private _playerVrfAllowance;
    IGameERC721 private erc721;

    // Constructor
    // @notice Initializes the contract
    // @param lords The address of the LORDS contract
    // @param ethAddress The address of the ETH contract
    // @param dao The address of the DAO contract
    // @param pgAddress The address of the PG contract
    // @param collectibleBeasts The address of the collectible beasts contract
    // @param terminalTimestamp The timestamp at which the game is terminal
    // @param randomnessContractAddress The address of the randomness contract
    // @param randomnessRotationInterval The interval at which the randomness contract rotates
    // @param oracleAddress The address of the price oracle contract
    // @param previousFirstPlace The address of the previous first place
    // @param previousSecondPlace The address of the previous second place
    // @param previousThirdPlace The address of the previous third place
    constructor(
        address lords,
        address ethAddress,
        address dao,
        address pgAddress,
        address collectibleBeasts,
        uint64 terminalTimestamp,
        address randomnessContractAddress,
        uint8 randomnessRotationInterval,
        address oracleAddress,
        address renderContract,
        address erc721Address
    ) {
        // init storage
        _lords = lords;
        _ethAddress = ethAddress;
        _dao = dao;
        _pgAddress = pgAddress;
        _collectibleBeasts = collectibleBeasts;
        _terminalTimestamp = terminalTimestamp;
        _randomnessContractAddress = randomnessContractAddress;
        _oracleAddress = oracleAddress;
        _defaultRenderer = renderContract;

        // TODO: Setting offchain uri here for later use, however it is not used in the current implementation
        erc721 = IGameERC721(erc721Address);

        // On mainnet, set genesis timestamp to LSV1.0 genesis to preserve same reward distribution schedule for V1.1
        if (block.chainid == GameConstants.MAINNET_CHAIN_ID) {
            // TODO: This is wrong one
            _genesisTimestamp = 1699552291;
        } else {
            // on non-mainnet, use the current block timestamp so tests run correctly
            _genesisTimestamp = uint64(block.timestamp);
        }

        // set the cost to play
        _costToPlay = GameConstants.COST_TO_PLAY;

        // give VRF provider approval for all ETH in the contract since the only
        // reason ETH will be in the contract is to cover VRF costs
        if (_networkSupportsVRF()) {
            IERC20(_ethAddress).approve(_randomnessContractAddress, type(uint256).max);
        }
    }

    // ------------------------------------------ //
    // ------------ Impl ------------------------ //
    // ------------------------------------------ //

    function receiveRandomWords(
        address requestorAddress,
        uint64 requestId,
        uint256[] memory randomWords,
        uint256[] memory data
    ) external override {
        // TODO: Review this oracle method. It should be rewritten
        // verify caller is the vrf contract
        if (msg.sender != _randomnessContractAddress) revert IGameErrors.CallerIsNotVRFContractError();

        // Verify requestor on mainnet
        // TODO: Figure out how to make this work for test with mock randomness contract
        uint256 chainId = block.chainid;
        if (_networkSupportsVRF()) {
            if (requestorAddress != address(this)) revert IGameErrors.VRFRequestorInvalidError();
        }

        uint256 rnd = randomWords[0];
        uint256 adventurerId = data[0];
        uint256 isSpecialsEntropy = data[1];

        // get adventurer
        AdventurerLib.Adventurer memory adventurer = _loadAdventurer(adventurerId);

        if (isSpecialsEntropy == 0) {
            processNewLevelSeed(
                requestorAddress,
                adventurer,
                adventurerId,
                rnd,
                requestId
            );
        } else {
            processItemSpecialsSeed(
                adventurer,
                requestorAddress,
                adventurerId,
                rnd,
                requestId
            );
        }

        if (adventurer.mutated) {
            _saveAdventurer(adventurer, adventurerId);
        }
    }

    /// New Game
    /// @notice Creates a new game of Loot Survivor
    /// @dev Starts a new game of Loot Survivor with the provided weapon and name.
    /// @param clientRewardAddress Address where client rewards should be sent.
    /// @param weapon A uint8 representing the weapon to start the game with. Valid options are: {wand: 12, book: 17, short sword: 46, club: 76}
    /// @param name A string value representing the player's name.
    /// @param delayReveal Whether the game should wait to reveal starting stats till after starter beast is defeated
    /// @param customRenderer A ContractAddress to use for rendering the NFT. Provide 0 to use the default renderer.
    /// @return A uint256 representing the adventurer id.
    function newGame(
        address clientRewardAddress,
        uint8 weapon,
        bytes32 name,
        bool delayReveal,
        address customRenderer
    ) external returns (uint256) {
        // assert game terminal time has not been reached
        _assertTerminalTimeNotReached();

        // assert provided weapon
        _assertValidStarterWeapon(weapon);

        // don't process payment distributions on Katana
        uint256 chainId = block.chainid;
        if (_networkSupportsVRF()) {
            // process payment for game and distribute rewards
            _processPaymentAndDistributeRewards(clientRewardAddress);

            // Pay Pragma $1 in ETH for VRF services for the game
            _payForVRF();
        }

        // start the game
        return _startGame(weapon, name, customRenderer, delayReveal);
    }

    /// Explore Function
    /// @notice Allows an adventurer to explore
    /// @param adventurerId A uint256 representing the ID of the adventurer.
    /// @param tillBeast A boolean flag indicating if the exploration continues until encountering a beast.
    function explore(uint256 adventurerId, bool tillBeast) external returns (ExploreResult[] memory) {
        // load player assets
        (AdventurerLib.Adventurer memory adventurer, uint64 levelSeed,) = _loadPlayerAssets(adventurerId);

        BagLib.Bag memory bag = _loadBag(adventurerId);

        // use an immutable adventurer for assertions
        AdventurerLib.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        _assertOwnership(adventurerId);
        _assertNotDead(immutableAdventurer);
        _assertNoStatUpgradesAvailable(immutableAdventurer);
        _assertNotInBattle(immutableAdventurer);
        _assertEntropySet(adventurerId);
        _assertNotAwaitingItemSpecials(adventurerId, immutableAdventurer, bag);
        if (_isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        ExploreResult[] memory emptyExploreResults = new ExploreResult[](0);

        // go explore
        ExploreResult[] memory exploreResults = _explore(
            adventurer,
            bag,
            emptyExploreResults,
            adventurerId,
            levelSeed,
            tillBeast
        );

        _saveAdventurer(adventurer, adventurerId);

        if (bag.mutated) {
            _saveBag(adventurerId, bag);
        }

        return exploreResults;
    }

    /// Attack Function
    /// @notice Allows an adventurer to attack a beast
    /// @param adventurerId A uint256 representing the ID of the adventurer.
    /// @param toTheDeath A boolean flag indicating if the attack should continue until either the adventurer or the beast is defeated.
    function attack(uint256 adventurerId, bool toTheDeath) external {
        // load player assets
        (AdventurerLib.Adventurer memory adventurer, uint64 levelSeed,) = _loadPlayerAssets(adventurerId);

        // use an immutable adventurer for assertions
        AdventurerLib.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        _assertOwnership(adventurerId);
        _assertNotDead(immutableAdventurer);
        _assertInBattle(immutableAdventurer);
        if (_isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // Allow Adventurer to attack starter beast before rnd from VRF comes in
        uint8 adventurerLevel = adventurer.getLevel();
        if (adventurerLevel > 1) {
            _assertEntropySet(adventurerId);
        }

        // get weapon specials
        uint16 itemSpecialsSeed = _loadAdventurerMetadata(adventurerId).itemSpecialsSeed;
        SpecialPowers memory weaponSpecials = LootLib.getSpecials(
            adventurer.equipment.weapon.id,
            adventurer.equipment.weapon.getGreatness(),
            itemSpecialsSeed
        );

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
        Beast memory beast = AdventurerLib.getBeast(
            adventurer.getLevel(),
            adventurer.equipment.weapon.id,
            beastSeed,
            beastHealthRnd,
            beastLevelRnd,
            beastSpecials1Rnd,
            beastSpecials2Rnd
        );

        // get weapon details
        Loot memory weapon = LootLib.getItem(adventurer.equipment.weapon.id);
        CombatSpec memory weaponCombatSpec = CombatSpec({
            tier: weapon.tier,
            itemType: weapon.itemType,
            level: adventurer.equipment.weapon.getGreatness(),
            specials: weaponSpecials
        });

        _attack(
            adventurer,
            weaponCombatSpec,
            adventurerId,
            levelSeed,
            beast,
            beastSeed,
            toTheDeath
        );

        _saveAdventurer(adventurer, adventurerId);
    }

    /// Flee Function
    /// @notice Allows an adventurer to flee from a beast
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param toTheDeath A boolean flag indicating if the flee attempt should continue until either the adventurer escapes or is defeated.
    function flee(uint256 adventurerId, bool toTheDeath) external {
        // load player assets
        (AdventurerLib.Adventurer memory adventurer, uint64 levelSeed,) = _loadPlayerAssets(adventurerId);

        // use an immutable adventurer for assertions
        AdventurerLib.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        _assertOwnership(adventurerId);
        _assertNotDead(immutableAdventurer);
        _assertInBattle(immutableAdventurer);
        _assertCantFleeStarterBeast(immutableAdventurer);
        _assertDexterityNotZero(immutableAdventurer);
        _assertEntropySet(adventurerId);
        if (_isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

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
        Beast memory beast = AdventurerLib.getBeast(
            adventurer.getLevel(),
            adventurer.equipment.weapon.id,
            beastSeed,
            beastHealthRnd,
            beastLevelRnd,
            beastSpecials1Rnd,
            beastSpecials2Rnd
        );

        // attempt to flee
        _flee(
            adventurer,
            adventurerId,
            levelSeed,
            beastSeed,
            beast,
            toTheDeath
        );

        // if adventurer died while attempting to flee, process death
        if (adventurer.health == 0) {
            _processAdventurerDeath(
                adventurer, adventurerId, beast.id, 0, false
            );
        }

        _saveAdventurer(adventurer, adventurerId);
    }

    /// Equip Function
    /// @notice Allows an adventurer to equip items from their bag
    /// @dev Calling this during battle will result in a beast counter-attack
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items A uint8 array representing the item IDs to equip.
    function equip(uint256 adventurerId, uint8[] memory items) external {
        // load player assets
        (AdventurerLib.Adventurer memory adventurer, uint64 levelSeed, BagLib.Bag memory bag) = _loadPlayerAssets(adventurerId);

        // assert action is valid
        _assertOwnership(adventurerId);
        _assertNotDead(adventurer);
        if (items.length == 0) revert IGameErrors.NoItemsError();
        if (items.length > 8) revert IGameErrors.TooManyItemsError();
        if (_isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // equip items and record the unequipped items for event
        uint8[] memory unequippedItems = _equipItems(adventurer, bag, adventurerId, items, false);

        _eventEquippedItems(adventurer, adventurerId, bag, items, unequippedItems);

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
            Beast memory beast = AdventurerLib.getBeast(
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
            IGameEvents.BattleDetails memory beastBattleDetails = _beastAttack(
                adventurer,
                adventurerId,
                beast,
                beastSeed,
                beastCritHitRnd,
                attackLocationRnd,
                false
            );

            // emit attacked by beast event
            _eventAttackedByBeast(adventurer, adventurerId, beastBattleDetails);

            // if adventurer died from counter attack, process death
            if (adventurer.health == 0) {
                _processAdventurerDeath(adventurer, adventurerId, beast.id, 0, false);
            }
        }

        // save adventurer
        _saveAdventurer(adventurer, adventurerId);

        // if the bag was mutated, pack and save it
        if (bag.mutated) {
            _saveBag(adventurerId, bag);
        }
    }

    /// Drop Function
    /// @notice Allows an adventurer to drop equipped items or items from their bag
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items A uint8 Array representing the IDs of the items to drop.
    function drop(uint256 adventurerId, uint8[] memory items) external {
        // load player assets
        (AdventurerLib.Adventurer memory adventurer, , BagLib.Bag memory bag) = _loadPlayerAssets(adventurerId);

        // assert action is valid (ownership of item is handled in internal function when we iterate over items)
        _assertOwnership(adventurerId);
        _assertNotDead(adventurer);
        if (items.length == 0) revert IGameErrors.NoItemsError();
        _assertCantDropDuringStarterBeast(adventurer);
        if (_isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // drop items
        _drop(adventurer, bag, adventurerId, items);

        // emit dropped items event
        _eventDroppedItems(adventurer, adventurerId, bag, items);

        // if the adventurer was mutated, save it
        if (adventurer.mutated) {
            _saveAdventurer(adventurer, adventurerId);
        }

        // if the bag was mutated, save it
        if (bag.mutated) {
            _saveBag(adventurerId, bag);
        }
    }

    /// Upgrade Function
    /// @notice Allows an adventurer to upgrade their stats, purchase potions, and buy new items.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param potions A uint8 representing the number of potions to purchase
    /// @param statUpgrades A Stats struct detailing the upgrades the adventurer wants to apply to their stats.
    /// @param items An array of ItemPurchase detailing the items the adventurer wishes to purchase during the upgrade.
    function upgrade(
        uint256 adventurerId,
        uint8 potions,
        StatsLib.Stats memory statUpgrades,
        ItemPurchase[] memory items
    ) external {
        // load player assets
        (AdventurerLib.Adventurer memory adventurer, , BagLib.Bag memory bag) = _loadPlayerAssets(adventurerId);

        AdventurerLib.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        _assertOwnership(adventurerId);
        _assertNotDead(immutableAdventurer);
        _assertNotInBattle(immutableAdventurer);
        _assertValidStatSelection(immutableAdventurer, statUpgrades);
        _assertEntropySet(adventurerId);
        _assertNotAwaitingItemSpecials(adventurerId, immutableAdventurer, bag);
        if (_isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // get number of stat upgrades available before we use them
        uint8 preUpgradeStatPoints = adventurer.statUpgradesAvailable;

        // reset stat upgrades available
        adventurer.statUpgradesAvailable = 0;

        // upgrade adventurer's stats
        adventurer.stats.applyStats(statUpgrades);

        // if adventurer upgraded vitality
        if (statUpgrades.vitality != 0) {
            // apply health boost
            adventurer.applyVitalityHealthBoost(statUpgrades.vitality);
        }

        // if the player is buying items, process purchases
        if (items.length != 0) {
            (LootWithPrice[] memory purchases, uint8[] memory equippedItems, uint8[] memory unequippedItems) = _buyItems(
                adventurer,
                bag,
                adventurerId,
                preUpgradeStatPoints,
                items
            );

            // emit purchased item event
            _eventPurchasedItems(adventurer, adventurerId, bag, purchases);

            // if purchase required equipment change,
            if (equippedItems.length != 0) {
                // emit equipped items event
                _eventEquippedItems(adventurer, adventurerId, bag, equippedItems, equippedItems);
            }
        }

        // if the player is buying potions as part of the upgrade, process purchase
        // @dev process potion purchase after items in case item purchases changes item stat boosts
        if (potions != 0) {
            _buyPotions(adventurer, adventurerId, potions);
        }

        // emit adventurer upgraded event
        _eventAdventurerUpgraded(adventurer, adventurerId, bag, statUpgrades);

        // if the upgrade mutated the adventurer's bag
        if (bag.mutated) {
            _saveBag(adventurerId, bag);
        }

        _saveAdventurer(adventurer, adventurerId);
    }

    /// Update Cost to Play
    /// @notice Updates the cost to play the game based on the current price of LORDS.
    /// @dev This function fetches the current price of LORDS from the oracle and recalculates the cost to play the game.
    /// @return The new cost to play the game in uint128.
    function updateCostToPlay() external returns (uint128) {
        uint256 previousPrice = _costToPlay;
        address oracleAddress = _oracleAddress;
        // TODO: Change this one, it's wrong
        uint256 lordsPrice = getAssetPriceMedian(oracleAddress, keccak256(abi.encodePacked(GameConstants.PRAGMA_LORDS_KEY)));

        // target price is the target price in cents * 10^8 because pragma uses 8 decimals for LORDS price
        uint256 targetPrice = GameConstants.TARGET_PRICE_USD_CENTS * 1e8;

        // new price is the target price (in cents) divided by the current lords price (in cents)
        uint128 newPrice = uint128((targetPrice / (lordsPrice * 100)) * 1e18);

        _costToPlay = newPrice;
        emit IGameEvents.PriceChangeEvent(previousPrice, newPrice, lordsPrice, msg.sender);

        return newPrice;
    }

    /// Set Custom Renderer
    /// @notice Allows an adventurer to set a custom renderer for their NFT.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param renderContract A address to use for rendering the NFT. Provide 0 to switch back to default renderer.
    function setCustomRenderer(uint256 adventurerId, address renderContract) external {
        if (_getOwner(adventurerId) != msg.sender) revert IGameErrors.NotOwnerError();
        _customRenderer[adventurerId] = renderContract;
    }

    // Increase VRF Allowance
    /// @notice Allows an adventurer to increase their VRF allowance.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param amount A uint128 representing the amount of VRF allowance to increase.
    function increaseVRFAllowance(uint256 adventurerId, uint128 amount) external {
        IERC20 ethDispatcher = IERC20(_ethAddress);
        ethDispatcher.safeTransferFrom(
            msg.sender,
            address(this),
            amount
        );
        uint128 currentAllowance = _playerVrfAllowance[adventurerId];
        _playerVrfAllowance[adventurerId] = currentAllowance + amount;
    }

    /// Update Adventurer Name
    /// @notice Allows an adventurer to update their name.
    /// @param adventurerId A adventurerId representing the unique ID of the adventurer.
    /// @param name A string representing the new name of the adventurer.
    function updateAdventurerName(uint256 adventurerId, bytes32 name) external {
        // verify caller owns adventurer
        _assertOwnership(adventurerId);

        // load adventurer (save gas by not loading boosts)
        AdventurerLib.Adventurer memory adventurer = _loadAdventurerNoBoosts(adventurerId);

        // no name changes for dead or expired adventurers
        _assertNotDead(adventurer);
        if (_isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // emit updated name event
        _adventurerName[adventurerId] = name;

        // emit updated name event
        emit IGameEvents.UpdatedAdventurerName(adventurerId, name);
    }

    /// Set Adventurer Obituary
    /// @notice Allows an adventurer to set their obituary.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param obituary A ByteArray representing the obituary of the adventurer.
    function setAdventurerObituary(uint256 adventurerId, bytes32 obituary) external {
        // assert caller owners adventurer
        _assertOwnership(adventurerId);

        // asset adventurer is dead
        AdventurerLib.Adventurer memory adventurer = _loadAdventurerNoBoosts(adventurerId);
        _assertIsDead(adventurer);

        // assert obituary has not already been set
        if (_adventurerObituary[adventurerId].length > 0) revert IGameErrors.ObituaryAlreadySetError();

        // assert OBITUARY_EXPIRY_DAYS have not passed since adventurer's death
        uint64 deathDate = _loadAdventurerMetadata(adventurerId).deathDate;
        uint64 expiryDate = deathDate + (GameConstants.OBITUARY_EXPIRY_DAYS * GameConstants.SECONDS_IN_DAY);
        if (expiryDate <= block.timestamp) revert IGameErrors.ObituaryWindowClosedError();

        // set adventurer obituary
        _adventurerObituary[adventurerId] = obituary;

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

    function getAdventurer(uint256 adventurerId) external override view returns (AdventurerLib.Adventurer memory) {
        return _loadAdventurer(adventurerId);
    }

    function getAdventurerName(uint256 adventurerId) external override view returns (bytes32) {
        return _adventurerName[adventurerId];
    }

    function getAdventurerObituary(uint256 adventurerId) external override view returns (bytes32) {
        return _adventurerObituary[adventurerId];
    }

    function getItemSpecials(uint256 adventurerId) external override view returns (AdventurerLib.ItemSpecial[] memory) {
        AdventurerLib.ItemSpecial[] memory itemSpecials = new AdventurerLib.ItemSpecial[](101);
        uint16 specialsSeed = _loadAdventurerMetadata(adventurerId).itemSpecialsSeed;

        // assert specials seed is not 0
        if (specialsSeed == 0) revert IGameErrors.ItemSpecialsUnavailableError();

        // TODO: Use constants here?
        for (uint8 itemId = 1; itemId <= 101; itemId++) {
            SpecialPowers memory specialPower = SpecialPowers({
                special1: LootLib.getSuffix(itemId, specialsSeed),
                special2: LootLib.getPrefix1(itemId, specialsSeed),
                special3: LootLib.getPrefix2(itemId, specialsSeed)
            });

            itemSpecials[itemId - 1] = AdventurerLib.ItemSpecial({
                itemId: itemId,
                specialPower: specialPower
            });
        }

        return itemSpecials;
    }


    function getRandomnessAddress() external override view returns (address) {
        return _randomnessContractAddress;
    }

    function usesCustomRenderer(uint256 adventurerId) external override view returns (bool) {
        return _customRenderer[adventurerId] != address(0);
    }

    function getCustomRenderer(uint256 adventurerId) external override view returns (address) {
        return _customRenderer[adventurerId];
    }

    function getPlayerVrfAllowance(uint256 adventurerId) external override view returns (uint128) {
        return _playerVrfAllowance[adventurerId];
    }

    function getAdventurerNoBoosts(uint256 adventurerId) external override view returns (AdventurerLib.Adventurer memory) {
        return _loadAdventurerNoBoosts(adventurerId);
    }

    function getAdventurerMeta(uint256 adventurerId) external override view returns (AdventurerMetadata memory) {
        return _loadAdventurerMetadata(adventurerId);
    }

    function getBag(uint256 adventurerId) external override view returns (BagLib.Bag memory) {
        return _loadBag(adventurerId);
    }

    function getMarket(uint256 adventurerId) external override view returns (uint8[] memory) {
        AdventurerLib.Adventurer memory adventurer = _loadAdventurer(adventurerId);
        return _getMarket(adventurerId, adventurer.statUpgradesAvailable);
    }

    function getPotionPrice(uint256 adventurerId) external override view returns (uint16) {
        return _getPotionPrice(adventurerId);
    }

    function getItemPrice(uint256 adventurerId, uint8 itemId) external override view returns (uint16) {
        return _getItemPrice(adventurerId, itemId);
    }

    function getAttackingBeast(uint256 adventurerId) external override view returns (Beast memory) {
        return _getAttackingBeast(adventurerId);
    }

    function getDaoAddress() external override view returns (address) {
        return _dao;
    }

    function getLordsAddress() external override view returns (address) {
        return _lords;
    }

    function getPgAddress() external override view returns (address) {
        return _pgAddress;
    }

    function getLeaderboard() external override view returns (Leaderboard memory) {
        return _leaderboard;
    }

    function getGameCount() external override view returns (uint256) {
        return _gameCount;
    }

    function obstacleCriticalHitChance(uint256 adventurerId) external override view returns (uint8) {
        AdventurerLib.Adventurer memory adventurer = _adventurers[adventurerId];
        return AdventurerLib.getDynamicCriticalHitChance(adventurer.getLevel());
    }

    function beastCriticalHitChance(uint256 adventurerId, bool isAmbush) external override view returns (uint8) {
        AdventurerLib.Adventurer memory adventurer = _adventurers[adventurerId];
        return BeastLib.getCriticalHitChance(adventurer.getLevel(), isAmbush);
    }

    function getCostToPlay() external override view returns (uint128) {
        return _getCostToPlay();
    }

    // ------------------------------------------ //
    // ------------ Internal Functions ---------- //
    // ------------------------------------------ //

    /// Set Adventurer Rank at Death (internal)
    /// @notice Allows an adventurer to set their rank at death.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param rankAtDeath A uint8 representing the rank at death of the adventurer.
    function _recordAdventurerRankAtDeath(uint256 adventurerId, uint8 rankAtDeath) internal {
        AdventurerMetadata memory adventurerMeta = _loadAdventurerMetadata(adventurerId);
        adventurerMeta.rankAtDeath = rankAtDeath;
        _adventurerMeta[adventurerId] = adventurerMeta;
    }

    /// Slay Expired Adventurers (internal)
    /// @notice Slay all expired adventurers.
    /// @dev This function is called daily to slay all expired adventurers.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _slayExpiredAdventurer(uint256 adventurerId) internal {
        // unpack adventurer from storage (no need for stat boosts)
        AdventurerLib.Adventurer memory adventurer = _loadAdventurerNoBoosts(adventurerId);

        // assert adventurer is not already dead
        _assertNotDead(adventurer);

        // assert adventurer is expired
        if (!_isExpired(adventurerId)) revert IGameErrors.AdventurerNotExpiredError();

        // slay adventurer by setting health to 0
        adventurer.health = 0;

        // handle adventurer death
        _processAdventurerDeath(adventurer, adventurerId, 0, 0, true);

        // save adventurer (gg)
        _saveAdventurerNoBoosts(adventurer, adventurerId);
    }

    /// Process Item Specials Randomness (internal)
    /// @notice Processes the randomness for item specials and emits an event.
    /// @dev This function is called when the randomness for item specials is received.
    /// @param requestorAddress A ContractAddress representing the address of the requestor.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemSpecialsSeed A uint256 representing the seed for item specials.
    /// @param requestId A uint64 representing the request ID.
    function processItemSpecialsSeed(
        AdventurerLib.Adventurer memory adventurer,
        address requestorAddress,
        uint256 adventurerId,
        uint256 itemSpecialsSeed,
        uint64 requestId
    ) internal {
        // downscale the uint256 to a u16 as that's adequate amount of entropy for item specials
        // and will make processing the item specials significantly more efficient than using a uint256
        uint16 itemSpecialsSeedUint16 = uint16(itemSpecialsSeed % AdventurerConstants.TWO_POW_16);

        _setItemSpecials(adventurerId, itemSpecialsSeedUint16);
        _eventReceivedItemSpecialsSeed(adventurerId, requestorAddress, itemSpecialsSeed, requestId);

        // get adventurer equipment
        EquipmentLib.ItemLeveledUp[] memory itemsLeveledUp = adventurer.equipment.getItemsLeveledUp(itemSpecialsSeedUint16);
        _eventItemsLeveledUp(adventurer, adventurerId, itemsLeveledUp);
    }

    /// Process VRF Randomness
    /// @notice Processes the randomness for VRF and emits an event.
    /// @dev This function is called when the randomness for VRF is received.
    /// @param requestorAddress A ContractAddress representing the address of the requestor.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A uint256 representing the entropy for the adventurer.
    /// @param requestId A uint64 representing the request ID.
    function processNewLevelSeed(
        address requestorAddress,
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint256 levelSeed,
        uint64 requestId
    ) internal {
        uint64 levelSeedUint64 = uint64(levelSeed % GameConstants.MAX_U64);
        _setLevelSeed(adventurerId, levelSeedUint64);
        _eventReceivedLevelSeed(adventurerId, requestorAddress, requestId);

        uint8 adventurerLevel = adventurer.getLevel();

        // If the adventurer is on level 2, they are waiting on this entropy to come in for the market to be available
        if (adventurerLevel == 2) {
            revealStartingStats(adventurer, adventurerId, levelSeedUint64);
            _eventUpgradesAvailable(adventurer, adventurerId);
        }
        else if (adventurerLevel > 2) {
            // emit upgrades available event
            _eventUpgradesAvailable(adventurer, adventurerId);
        }
    }

    /// Process Starting Entropy
    /// @notice Processes the starting entropy for the adventurer and emits an event.
    /// @dev This function is called when the starting entropy for the adventurer is received.
    /// @param adventurer A reference to the Adventurer object.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A u64 representing the level seed for the adventurer.
    function revealStartingStats(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId, uint64 levelSeed) internal pure {
        // reveal and apply starting stats
        adventurer.stats = StatsLib.generateStartingStats(levelSeed);

        // increase adventurer's health for any vitality they received
        uint16 maxHealth = AdventurerLib.getMaxHealth(adventurer.stats);
        adventurer.health += maxHealth - AdventurerConstants.STARTING_HEALTH;

        // flag adventurer as mutated so it gets saved at end of execution
        adventurer.mutated = true;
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

    /// Request Randomness
    /// @notice Requests randomness for the adventurer and emits an event.
    /// @dev This function is called when the randomness for VRF is received.
    /// @param seed A uint64 representing the seed for the randomness.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemSpecials A uint8 representing the item specials.
    function _requestRandomness(
        uint64 seed,
        uint256 adventurerId,
        uint8 itemSpecials
    ) internal {
        // TODO: Implement oracle here
//        address randomnessAddress = _randomnessContractAddress;
//
//
//        // Request the randomness
//        IRandomness randomnessDispatcher = IRandomness(randomnessAddress);
//
//        // Get base vrf callback fee
//        uint128 maxCallbackFeeBase = _getVrfMaxCallbackFee();

        // Get adventurer specific vrf callback fee
        uint128 playerVrfAllowance = _playerVrfAllowance[adventurerId];

//        // Calculate total callback fee
//        uint128 maxCallbackFeeTotal = maxCallbackFeeBase + playerVrfAllowance;
//
//        bytes memory requestData = abi.encode(adventurerId, uint256(itemSpecials));
//
//        // Request the randomness
//        randomnessDispatcher.requestRandom(
//            seed,
//            address(this),
//            maxCallbackFeeTotal,
//            PRAGMA_PUBLISH_DELAY,
//            PRAGMA_NUM_WORDS,
//            requestData
//        );

        // zero out player vrf allowance
        if (playerVrfAllowance != 0) {
            _playerVrfAllowance[adventurerId] = 0;
        }
    }

    /// Assert Terminal Time Not Reached
    /// @notice Asserts that the terminal time has not been reached.
    /// @dev This function checks if the terminal time has been reached and asserts if it has.
    function _assertTerminalTimeNotReached() internal view {
        uint256 currentTimestamp = block.timestamp;
        uint256 terminalTimestamp = _terminalTimestamp;
        if (terminalTimestamp != 0 && currentTimestamp >= terminalTimestamp)
            revert IGameErrors.TerminalTimeReachedError();
    }

    /// Process Beast Death
    /// @notice Processes the death of a beast and emits an event.
    /// @dev This function is called when a beast is slain.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param beast A reference to the Beast object.
    /// @param beastSeed A uint128 representing the seed of the beast.
    /// @param damageDealt A uint16 representing the damage dealt to the beast.
    /// @param criticalHit A boolean representing whether the attack was a critical hit.
    function _processBeastDeath(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        Beast memory beast,
        uint32 beastSeed,
        uint16 damageDealt,
        bool criticalHit
    ) internal {
        // zero out beast health
        adventurer.beastHealth = 0;

        // reset battle action count to reset battle randomness
        adventurer.battleActionCount = 0;

        // get gold reward and increase adventurers gold
        uint16 goldEarned = beast.getGoldReward();
        uint16 ringBonus = AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, goldEarned);
        adventurer.increaseGold(goldEarned + ringBonus);

        // get xp reward and increase adventurers xp
        uint16 xpEarnedAdventurer = beast.getXpReward(adventurer.getLevel());
        (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(xpEarnedAdventurer);

        // items use adventurer xp with an item multiplier so they level faster than Adventurer
        uint16 xpEarnedItems = xpEarnedAdventurer * AdventurerConstants.ITEM_XP_MULTIPLIER_BEASTS;
        // assigning xp to items is more complex so we delegate to an internal function
        EquipmentLib.ItemLeveledUp[] memory itemsLeveledUp = _grantXpToEquippedItems(
            adventurer,
            adventurerId,
            xpEarnedItems
        );

        // emit slayed beast event
        _eventSlayedBeast(
            adventurer,
            adventurerId,
            beastSeed,
            beast,
            damageDealt,
            criticalHit,
            xpEarnedAdventurer,
            xpEarnedItems,
            goldEarned
        );

        // if any items leveled up
        if (itemsLeveledUp.length > 0) {
            // emit event
            _eventItemsLeveledUp(adventurer, adventurerId, itemsLeveledUp);
        }

        // if adventurer gained stat points
        if (adventurer.statUpgradesAvailable > 0) {
            // emit events
            _processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
        }

        // if beast beast level is above collectible threshold
        if (beast.combatSpec.level >= AdventurerConstants.BEAST_SPECIAL_NAME_LEVEL_UNLOCK) {
            uint256 chainId = block.chainid;
            if (_networkSupportsVRF()) {
                // mint beast to the owner of the adventurer
                _mintBeast(beast, _getOwner(adventurerId));
            }
        }
    }

    /// Mint Beast
    /// @notice Mints a beast and emits an event.
    /// @dev This function is called when a beast is slain.
    /// @param beast A reference to the Beast object.
    /// @param toAddress A ContractAddress representing the address to mint the beast to.
    function _mintBeast(Beast memory beast, address toAddress) internal {
        // TODO: Implement this (minting of beasts)
//        ILeetLoot collectibleBeastsContract = ILeetLoot(_collectibleBeasts);
//
//        bool isBeastMinted = collectibleBeastsContract.isMinted(
//            beast.id,
//            beast.combatSpec.specials.special2,
//            beast.combatSpec.specials.special3
//        );
//
//        address beastsMinter = collectibleBeastsContract.getMinter();
//
//        if (!isBeastMinted && beastsMinter == address(this)) {
//            collectibleBeastsContract.mint(
//                toAddress,
//                beast.id,
//                beast.combatSpec.specials.special2,
//                beast.combatSpec.specials.special3,
//                beast.combatSpec.level,
//                beast.startingHealth
//            );
//        }
    }

    /// Process Adventurer Death
    /// @notice Processes the death of an adventurer and emits an event.
    /// @dev This function is called when an adventurer dies.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param beastId A uint8 representing the ID of the beast that killed the adventurer.
    /// @param obstacleId A uint8 representing the ID of the obstacle that killed the adventurer.
    function _processAdventurerDeath(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 beastId,
        uint8 obstacleId,
        bool killedByOldAge
    ) internal {
        uint64 levelSeed = _getLevelSeed(adventurerId);
        IGameEvents.AdventurerState memory adventurerState = IGameEvents.AdventurerState({
            owner: _getOwner(adventurerId),
            adventurerId: adventurerId,
            levelSeed: levelSeed,
            adventurer: adventurer
        });

        IGameEvents.DeathDetails memory deathDetails = IGameEvents.DeathDetails({
            killedByBeast: beastId,
            killedByObstacle: obstacleId,
            killedByOldAge: killedByOldAge
        });

        _setDeathDate(adventurerId);

        _eventAdventurerDied(adventurerState, deathDetails);

        // and adventurer got a top score
        if (_isTopScore(adventurer.xp)) {
            // update the leaderboard
            _updateLeaderboard(adventurerId, adventurer);
        }
    }

    function _setDeathDate(uint256 adventurerId) internal {
        AdventurerMetadata memory adventurerMeta = _adventurerMeta[adventurerId];
        adventurerMeta.deathDate = uint64(block.timestamp);
        _adventurerMeta[adventurerId] = adventurerMeta;
    }

    function _setLevelSeed(uint256 adventurerId, uint64 seed) internal {
        AdventurerMetadata storage adventurerMeta = _adventurerMeta[adventurerId];
        adventurerMeta.levelSeed = seed;
    }

    function _setItemSpecials(uint256 adventurerId, uint16 itemSpecialsSeed) internal {
        AdventurerMetadata storage adventurerMeta = _adventurerMeta[adventurerId];

        // reserve zero for unset item specials
        if (itemSpecialsSeed == 0) {
            adventurerMeta.itemSpecialsSeed = itemSpecialsSeed + 1;
        } else {
            adventurerMeta.itemSpecialsSeed = itemSpecialsSeed;
        }
    }

    function _lordsDispatcher() internal view returns (IERC20) {
        return IERC20(_lords);
    }

    function _calculatePayout(uint256 bp, uint128 price) internal pure returns (uint256) {
        return (bp * uint256(price)) / 1000;
    }

    function _getCostToPlay() internal view returns (uint128) {
        return _costToPlay;
    }

    /// Get Reward Distribution
    /// @notice Retrieves the reward distribution for the game and emits an event.
    /// @dev This function calculates the reward distribution based on the cost to play and the game count.
    /// @return Rewards The reward distribution for the game.
    function _getRewardDistribution() internal view returns (Rewards memory) {
        uint128 costToPlay = _costToPlay;

        // Alternate contract reward between PG and Biblo for each game
        // @dev this reduces total erc20 transfers per game
        uint256 gameCount = _gameCount;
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
        IERC20 ethDispatcher = IERC20(_ethAddress);
        uint128 oneDollarWei = _dollarToWei(GameConstants.VRF_COST_PER_GAME);

        // transfer $1 worth of ETH from user to game contract to cover VRF premiums and gas for callbacks
        ethDispatcher.safeTransferFrom(msg.sender, address(this), oneDollarWei);
    }

    /// Convert Dollar to Wei
    /// @notice Converts a dollar amount to Wei based on the current price of ETH.
    /// @dev This function fetches the current price of ETH from the Pragma Oracle and converts the dollar amount to Wei.
    /// @param usd A uint128 representing the dollar amount to convert to Wei.
    /// @return A uint128 representing the converted Wei amount.
    function _dollarToWei(uint128 usd) internal pure returns (uint128) {
        // TODO: Use oracle feed here
        uint256 decimals = 18;
        uint256 price = 1000_00000000;
        return uint128((usd * (10 ** uint128(decimals)) * 1e18) / (price * 1e8));
    }

    /// Process Payment and Distribute Rewards
    /// @notice Processes the payment and distributes the rewards to the appropriate addresses.
    /// @dev This function is called when the payment is processed and the rewards are distributed.
    /// @param clientAddress A ContractAddress representing the address of the client.
    function _processPaymentAndDistributeRewards(address clientAddress) internal {
        Rewards memory rewards = _getRewardDistribution();

        address caller = msg.sender;
        address daoAddress = _dao;
        address pgAddress = _pgAddress;
        address firstPlaceAddress = _getOwner(_leaderboard.first.adventurerId);
        address secondPlaceAddress = _getOwner(_leaderboard.second.adventurerId);
        address thirdPlaceAddress = _getOwner(_leaderboard.third.adventurerId);

        // wait until we have three decent scores before rewarding top scores
        // this removes incentive to quickly play and die with bots
        if (_leaderboard.third.xp < GameConstants.MINIMUM_SCORE_FOR_PAYOUTS) {
            // pay out to the top scores on the game previous contract
            firstPlaceAddress = _pgAddress;
            secondPlaceAddress = _dao;
            thirdPlaceAddress = _dao;
            _leaderboard.first.adventurerId = 0;
            _leaderboard.second.adventurerId = 0;
            _leaderboard.third.adventurerId = 0;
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

        _eventRewardDistribution(
            IGameEvents.PlayerReward({
                adventurerId: _leaderboard.first.adventurerId,
                rank: 1,
                amount: rewards.FIRST_PLACE,
                playerAddress: firstPlaceAddress
            }),
            IGameEvents.PlayerReward({
                adventurerId: _leaderboard.second.adventurerId,
                rank: 2,
                amount: rewards.SECOND_PLACE,
                playerAddress: secondPlaceAddress
            }),
            IGameEvents.PlayerReward({
                adventurerId: _leaderboard.third.adventurerId,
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
    /// @param customRenderer A ContractAddress representing the address of the custom renderer.
    /// @return A uint256 representing the adventurer id.
    function _startGame(
        uint8 weapon,
        bytes32 name,
        address customRenderer,
        bool delayStatReveal
    ) internal returns (uint256) {
        // increment adventurer id (first adventurer is id 1)
        uint256 adventurerId = _gameCount + 1;

        // generate a new adventurer using the provided started weapon
        AdventurerLib.Adventurer memory adventurer = AdventurerLib.createAdventurer(weapon);

        // create meta data for the adventurer
        AdventurerMetadata memory adventurerMeta = AdventurerMetadataLib.newAdventurer(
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
        if (!delayStatReveal && _networkSupportsVRF()) {
            _requestRandomness(uint64(adventurerId), adventurerId, 0);
        }

        // increment the adventurer id counter
        _gameCount = adventurerId;

        // set custom renderer if provided
        if (customRenderer != address(0)) {
            _customRenderer[adventurerId] = customRenderer;
        }

        erc721.mint(msg.sender, adventurerId);

        // emit events
        _eventStartGame(
            adventurer,
            adventurerId,
            adventurerMeta,
            name,
            customRenderer
        );
        _eventAmbushedByBeast(
            adventurer,
            adventurerId,
            beastBattleDetails
        );

        // save adventurer details
        _saveAdventurerName(adventurerId, name);
        _saveAdventurerMetadata(adventurerId, adventurerMeta);
        _saveAdventurerNoBoosts(adventurer, adventurerId);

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
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 startingWeapon
    ) internal pure returns (IGameEvents.BattleDetails memory) {
        uint32 beastSeed = uint32(adventurerId % AdventurerConstants.TWO_POW_32);

        // generate starter beast which will have weak armor against the adventurers starter weapon
        Beast memory starterBeast = BeastLib.getStarterBeast(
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

    /// Explore
    /// @notice Allows the adventurer to explore the world and encounter beasts, obstacles, or discoveries.
    /// @dev This function is called when the adventurer explores the world.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A uint256 representing the entropy for the adventurer.
    /// @param exploreTillBeast A bool representing whether to explore until a beast is encountered.
    function _explore(
        AdventurerLib.Adventurer memory adventurer,
        BagLib.Bag memory bag,
        ExploreResult[] memory exploreResults,
        uint256 adventurerId,
        uint64 levelSeed,
        bool exploreTillBeast
    ) internal returns (ExploreResult[] memory) {
        (
            uint32 rnd1Uint32,
            ,
            uint16 rnd3Uint16,
            uint16 rnd4Uint16,
            uint8 rnd5Uint8,
            uint8 rnd6Uint8,
            uint8 rnd7Uint8,
            uint8 exploreRnd
        ) = AdventurerLib.getRandomness(
            adventurer.xp,
            levelSeed
        );

        // go exploring
        ExploreResult exploreResult = AdventurerLib.getRandomExplore(exploreRnd);
        // TODO: This is highly inefficient, review later
        ExploreResult[] memory newExploreResults = _appendNewExploreResults(exploreResults, exploreResult);

        if (exploreResult == ExploreResult.Beast) {
            _beastEncounter(
                adventurer,
                adventurerId,
                rnd1Uint32, // seed
                rnd3Uint16, // healthRnd
                rnd4Uint16, // levelRnd
                rnd5Uint8, // dmgLocationRnd
                rnd6Uint8, // critHitRnd
                rnd7Uint8, // ambushRnd
                rnd5Uint8, // use same entropy for crit hit, initial attack location, and beast specials
                rnd6Uint8 // to create some fun organic lore for the beast special names
            );
        } else if (exploreResult == ExploreResult.Obstacle) {
            _obstacleEncounter(
                adventurer,
                adventurerId,
                rnd1Uint32, // seed
                rnd4Uint16, // levelRnd
                rnd5Uint8, // dmgLocationRnd
                rnd6Uint8, // critHitRnd
                rnd7Uint8 // dodgeRnd
            );
        } else if (exploreResult == ExploreResult.Discovery) {
            _processDiscovery(
                adventurer,
                bag,
                adventurerId,
                rnd5Uint8, // discoveryTypeRnd
                rnd6Uint8, // amountRnd1
                rnd7Uint8 // amountRnd2
            );
        }

        // if explore_till_beast is true and adventurer can still explore
        if (exploreTillBeast && adventurer.canExplore()) {
            // Keep exploring
            _explore(
                adventurer,
                bag,
                newExploreResults,
                adventurerId,
                levelSeed,
                exploreTillBeast
            );
        }

        return newExploreResults;
    }

    function _appendNewExploreResults(
        ExploreResult[] memory exploreResults,
        ExploreResult newExploreResult
    ) internal pure returns (ExploreResult[] memory) {
        ExploreResult[] memory newExploreResults = new ExploreResult[](exploreResults.length + 1);
        for (uint256 index = 0; index < exploreResults.length; index++) {
            newExploreResults[index] = exploreResults[index];
        }
        newExploreResults[exploreResults.length] = newExploreResult;
        return newExploreResults;
    }

    function _aliveNoBeastNoUpgrades(AdventurerLib.Adventurer memory self) internal pure returns (bool) {
        return self.health != 0 && self.beastHealth == 0 && self.statUpgradesAvailable == 0;
    }

    /// Process Discovery
    /// @notice Processes the discovery for the adventurer and emits an event.
    /// @dev This function is called when the adventurer discovers something.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _processDiscovery(
        AdventurerLib.Adventurer memory adventurer,
        BagLib.Bag memory bag,
        uint256 adventurerId,
        uint8 discoveryTypeRnd,
        uint8 amountRnd1,
        uint8 amountRnd2
    ) internal {
        // get discovery type
        (DiscoveryType discoveryType, uint16 amount, uint8 itemId) = AdventurerLib.getDiscovery(
            adventurer.getLevel(),
            discoveryTypeRnd,
            amountRnd1,
            amountRnd2
        );

        // Grant adventurer XP to progress entropy
        (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(AdventurerConstants.XP_FOR_DISCOVERIES);

        // handle discovery type
        if (discoveryType == DiscoveryType.Gold) {
            adventurer.increaseGold(amount);
            _eventDiscoveredGold(adventurer, adventurerId, amount);
        } else if (discoveryType == DiscoveryType.Health) {
            adventurer.increaseHealth(amount);
            _eventDiscoveredHealth(adventurer, adventurerId, amount);
        } else if (discoveryType == DiscoveryType.Loot) {
            (bool itemInBag,) = bag.contains(itemId);

            bool isSlotFree = adventurer.equipment.isSlotFreeItemId(itemId);

            // if the bag is full and the slot is not free
            bool inventoryFull = bag.isFull() && !isSlotFree;

            // if item is in adventurers bag, is equipped or inventory is full
            if (itemInBag || adventurer.equipment.isEquipped(itemId) || inventoryFull) {
                // we replace item discovery with gold based on market value of the item
                uint16 goldAmount = 0;
                Tier itemTier = LootLib.getTier(itemId);
                if (itemTier == Tier.T1) goldAmount = 20;
                else if (itemTier == Tier.T2) goldAmount = 16;
                else if (itemTier == Tier.T3) goldAmount = 12;
                else if (itemTier == Tier.T4) goldAmount = 8;
                else if (itemTier == Tier.T5) goldAmount = 4;
                else revert IGameErrors.InvalidItemError();

                adventurer.increaseGold(goldAmount);
                _eventDiscoveredGold(adventurer, adventurerId, goldAmount);
                // if the item is not already owned or equipped and the adventurer has space for it
            } else {
                // no items will be dropped as part of discovery
                uint8[] memory droppedItems = new uint8[](0);
                uint8[] memory equippedItems = new uint8[](0);
                uint8[] memory baggedItems = new uint8[](0);

                ItemLib.Item memory item = ItemLib.newItem(itemId);
                if (isSlotFree) {
                    // equip the item
                    adventurer.equipment.equip(item);
                    equippedItems = new uint8[](1);
                    equippedItems[0] = itemId;
                } else {
                    // otherwise toss it in bag
                    bag.addItem(item);
                    baggedItems = new uint8[](1);
                    baggedItems[0] = itemId;
                }
                _eventDiscoveredLoot(adventurer, adventurerId, itemId);
                _eventEquipmentChanged(adventurer, adventurerId, bag, equippedItems, baggedItems, droppedItems);
            }
        }

        // check for level up
        if (adventurer.statUpgradesAvailable != 0) {
            // process level up
            _processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
        }
    }

    /// Beast Encounter
    /// @notice Handles the encounter with a beast and returns the battle details.
    /// @dev This function is called when the adventurer encounters a beast.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param seed A uint32 representing the seed for the beast.
    function _beastEncounter(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        uint16 healthRnd,
        uint16 levelRnd,
        uint8 dmgLocationRnd,
        uint8 critHitRnd,
        uint8 ambushRnd,
        uint8 specials1Rnd,
        uint8 specials2Rnd
    ) internal {
        uint8 adventurerLevel = adventurer.getLevel();

        Beast memory beast = AdventurerLib.getBeast(
            adventurerLevel,
            adventurer.equipment.weapon.id,
            seed,
            healthRnd,
            levelRnd,
            specials1Rnd,
            specials2Rnd
        );

        // init beast health on adventurer
        // @dev: this is only info about beast that we store onchain
        adventurer.beastHealth = beast.startingHealth;

        // check if beast ambushed adventurer
        bool isAmbush = AdventurerLib.isAmbushed(
            adventurerLevel,
            adventurer.stats.wisdom,
            ambushRnd
        );

        // if adventurer was ambushed
        if (isAmbush) {
            // process beast attack
            IGameEvents.BattleDetails memory beastBattleDetails = _beastAttack(
                adventurer,
                adventurerId,
                beast,
                seed,
                critHitRnd,
                dmgLocationRnd,
                isAmbush
            );

            _eventAmbushedByBeast(adventurer, adventurerId, beastBattleDetails);

            if (adventurer.health == 0) {
                _processAdventurerDeath(adventurer, adventurerId, beast.id, 0, false);
                return;
            }
        } else {
            // Emit Discover Beast event
            _eventDiscoveredBeast(adventurer, adventurerId, seed, beast);
        }
    }

    /// Obstacle Encounter
    /// @notice Handles the encounter with an obstacle and returns the battle details.
    /// @dev This function is called when the adventurer encounters an obstacle.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _obstacleEncounter(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        uint16 levelRnd,
        uint8 dmgLocationRnd,
        uint8 critHitRnd,
        uint8 dodgeRnd
    ) internal {
        // get adventurer's level
        uint8 adventurerLevel = adventurer.getLevel();

        // get random obstacle
        Obstacle memory obstacle = AdventurerLib.getRandomObstacle(adventurerLevel, seed, levelRnd);

        // get a random attack location for the obstacle
        Slot damageSlot = AdventurerLib.getAttackLocation(dmgLocationRnd);

        // get armor at the location being attacked
        ItemLib.Item memory armor = adventurer.equipment.getItemAtSlot(damageSlot);

        // get damage from obstacle
        (CombatResult memory combatResult,) = adventurer.getObstacleDamage(obstacle, armor, critHitRnd);

        // pull damage taken out of combat result for easy access
        uint16 damageTaken = combatResult.totalDamage;

        // get base xp reward for obstacle
        uint16 baseReward = obstacle.getXpReward(adventurerLevel);

        // get item xp reward for obstacle
        uint16 itemXpReward = baseReward * AdventurerConstants.ITEM_XP_MULTIPLIER_OBSTACLES;

        // create obstacle details for event
        IGameEvents.ObstacleDetails memory obstacleDetails = IGameEvents.ObstacleDetails({
            id: obstacle.id,
            level: obstacle.combatSpec.level,
            damageTaken: damageTaken,
            damageLocation: CombatLib.slotToU8(damageSlot),
            criticalHit: combatResult.criticalHitBonus > 0,
            adventurerXpReward: baseReward,
            itemXpReward: itemXpReward
        });

        // attempt to dodge obstacle
        bool dodged = CombatLib.abilityBasedAvoidThreat(
            adventurerLevel,
            adventurer.stats.intelligence,
            dodgeRnd
        );

        // if adventurer did not dodge obstacle
        if (!dodged) {
            // adventurer takes damage
            adventurer.decreaseHealth(damageTaken);

            // if adventurer died
            if (adventurer.health == 0) {
                // emit obstacle encounter event
                _eventObstacleEncounter(adventurer, adventurerId, dodged, obstacleDetails);
                // process death
                _processAdventurerDeath(adventurer, adventurerId, 0, obstacle.id, false);
                // return without granting xp to adventurer or items
                return;
            }
        }

        // grant adventurer xp and get previous and new level
        (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(baseReward);

        // grant items xp and get array of items that leveled up
        EquipmentLib.ItemLeveledUp[] memory itemsLeveledUp = _grantXpToEquippedItems(
            adventurer, adventurerId, itemXpReward
        );

        // emit obstacle encounter event after granting xp to adventurer and items
        _eventObstacleEncounter(adventurer, adventurerId, dodged, obstacleDetails);

        // if items leveled up
        if (itemsLeveledUp.length > 0) {
            // emit item leveled up event
            _eventItemsLeveledUp(adventurer, adventurerId, itemsLeveledUp);
        }

        // if adventurer got new stat upgrades
        if (adventurer.statUpgradesAvailable > 0) {
            // emit leveled up event
            _processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
        }
    }

    // @notice Grants XP to items currently equipped by an adventurer, and processes any level ups.//
    // @dev This function does three main things:
    //   1. Iterates through each of the equipped items for the given adventurer.
    //   2. Increases the XP for the equipped item. If the item levels up, it processes the level up and updates the item.
    //   3. If any items have leveled up, emits an `ItemsLeveledUp` event.//
    // @param self The contract's state reference.
    // @param adventurer Reference to the adventurer's state.
    // @param adventurerId Unique identifier for the adventurer.
    // @param xpAmount Amount of XP to grant to each equipped item.
    // @return Array of items that leveled up.
    function _grantXpToEquippedItems(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint16 xpAmount
    ) internal returns (EquipmentLib.ItemLeveledUp[] memory) {
        // initialize an array to store items that leveled up
        EquipmentLib.ItemLeveledUp[] memory itemsLeveledUp = new EquipmentLib.ItemLeveledUp[](adventurer.getEquippedItems().length);
        ItemLib.Item[] memory equippedItems = adventurer.getEquippedItems();
        uint256 itemsLeveledUpCount = 0;

        for (uint256 index = 0; index < equippedItems.length; index++) {
            // get item
            ItemLib.Item memory item = equippedItems[index];

            // get item slot
            Slot itemSlot = LootLib.getSlot(item.id);

            // increase item xp and record previous and new level
            (uint8 previousLevel, uint8 newLevel) = adventurer.equipment.increaseItemXPAtSlot(
                itemSlot,
                xpAmount
            );

            // if item leveled up
            if (newLevel > previousLevel) {
                // process level up
                EquipmentLib.ItemLeveledUp memory updatedItem = _processItemLevelUp(
                    adventurer,
                    adventurerId,
                    adventurer.equipment.getItemAtSlot(itemSlot),
                    previousLevel,
                    newLevel
                );

                // add item to list of items that leveled up to be emitted in event
                itemsLeveledUp[itemsLeveledUpCount] = updatedItem;
                itemsLeveledUpCount++;
            }
        }

        // TODO: Use this for other cases
        // Resize the itemsLeveledUp array to the correct size
        assembly {
            mstore(itemsLeveledUp, itemsLeveledUpCount)
        }

        return itemsLeveledUp;
    }

    /// Process Item Level Up
    /// @notice Processes the level up for an item and returns the updated item.
    /// @dev This function is called when an item levels up.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item A reference to the item.
    /// @param previousLevel A uint8 representing the previous level of the item.
    /// @param newLevel A uint8 representing the new level of the item.
    /// @return ItemLeveledUp The updated item.
    function _processItemLevelUp(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        ItemLib.Item memory item,
        uint8 previousLevel,
        uint8 newLevel
    ) internal returns (EquipmentLib.ItemLeveledUp memory) {
        // if item reached max greatness level
        if (newLevel == AdventurerConstants.ITEM_MAX_GREATNESS) {
            // adventurer receives a bonus stat upgrade point
            adventurer.increaseStatUpgradesAvailable(AdventurerConstants.MAX_GREATNESS_STAT_BONUS);
        }

        // check if item unlocked specials as part of level up
        (bool suffixUnlocked, bool prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);

        // get item specials seed
        SpecialPowers memory specials;
        uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
        if (itemSpecialsSeed != 0) {
            specials = LootLib.getSpecials(item.id, item.getGreatness(), itemSpecialsSeed);
        } else {
            specials = SpecialPowers ({ special1 : 0, special2 : 0, special3 : 0 });
        }

        // if specials were unlocked
        if (suffixUnlocked || prefixesUnlocked) {
            // check if we already have the vrf seed for the item specials
            if (itemSpecialsSeed == 0) {
                // if suffix was unlocked, apply stat boosts for suffix special to adventurer
                if (suffixUnlocked) {
                    // apply stat boosts for suffix special to adventurer
                    adventurer.stats.applySuffixBoost(specials.special1);
                    // apply health boost for any vitality gained (one time event)
                    adventurer.applyHealthBoostFromVitalityUnlock(specials);
                }
            } else {
                // if the contract doesn't have an item specials seed from vrf yet
                // we need to request one but only once so we use a flag to ensure we only request for first item
                if (!adventurer.awaitingItemSpecials) {
                    adventurer.awaitingItemSpecials = true;

                    _eventRequestedItemSpecialsSeed(adventurerId, _randomnessContractAddress);

                    if (_networkSupportsVRF()) {
                        _requestRandomness(uint64(adventurerId), adventurerId, 1);
                    } else {
                        // if we are running on a network that doesn't support vrf
                        // we generate a basic seed using item.xp + item.id
                        uint16 newItemSpecialsSeed = item.xp + item.id;

                        // set the seed in the contract
                        _setItemSpecialsSeed(adventurerId, newItemSpecialsSeed);

                        // get specials for the item
                        specials = LootLib.getSpecials(item.id, item.getGreatness(), itemSpecialsSeed);

                        // if suffix was unlocked, apply stat boosts for suffix special to adventurer
                        if (suffixUnlocked) {
                            // apply stat boosts for suffix special to adventurer
                            adventurer.stats.applySuffixBoost(specials.special1);
                            // apply health boost for any vitality gained (one time event)
                            adventurer.applyHealthBoostFromVitalityUnlock(specials);
                        }
                    }
                }
            }
        }

        return EquipmentLib.ItemLeveledUp({
            itemId: item.id,
            previousLevel: previousLevel,
            newLevel: newLevel,
            suffixUnlocked: suffixUnlocked,
            prefixesUnlocked: prefixesUnlocked,
            specials: specials
        });
    }

    function _networkSupportsVRF() internal view returns (bool) {
        uint256 chainId = block.chainid;
        return chainId == GameConstants.MAINNET_CHAIN_ID || chainId == GameConstants.SEPOLIA_CHAIN_ID;
    }

    /// @notice Executes an adventurer's attack on a beast and manages the consequences of the combat
    /// @dev This function covers the entire combat process between an adventurer and a beast, including generating randomness for combat, handling the aftermath of the attack, and any subsequent counter-attacks by the beast.
    /// @param adventurer The attacking adventurer
    /// @param weaponCombatSpec The combat specifications of the adventurer's weapon
    /// @param adventurerId The unique identifier of the adventurer
    /// @param levelSeed A random value tied to the adventurer to aid in determining certain random aspects of the combat
    /// @param beast The defending beast
    /// @param beastSeed The seed associated with the beast
    /// @param fightToTheDeath Flag to indicate whether the adventurer should continue attacking until either they or the beast is defeated
    function _attack(
        AdventurerLib.Adventurer memory adventurer,
        CombatSpec memory weaponCombatSpec,
        uint256 adventurerId,
        uint64 levelSeed,
        Beast memory beast,
        uint32 beastSeed,
        bool fightToTheDeath
    ) internal {
        // get randomness for combat
        (, uint8 adventurerCritHitRnd, uint8 beastCritHitRnd, uint8 attackLocationRnd) = AdventurerLib.getBattleRandomness(
            adventurer.xp,
            adventurer.battleActionCount,
            levelSeed
        );

        // increment battle action count (ensures each battle action has unique randomness)
        adventurer.incrementBattleActionCount();

        // attack beast and get combat result that provides damage breakdown
        CombatResult memory combatResult = adventurer.attack(weaponCombatSpec, beast, adventurerCritHitRnd);

        // provide critical hit as a boolean for events
        bool isCriticalHit = combatResult.criticalHitBonus > 0;

        // if the damage dealt exceeds the beasts health
        if (combatResult.totalDamage >= adventurer.beastHealth) {
            // process beast death
            _processBeastDeath(adventurer, adventurerId, beast, beastSeed, combatResult.totalDamage, isCriticalHit);
        } else {
            // if beast survived the attack, deduct damage dealt
            adventurer.beastHealth -= combatResult.totalDamage;

            // process beast counter attack
            IGameEvents.BattleDetails memory attackedByBeastDetails = _beastAttack(
                adventurer,
                adventurerId,
                beast,
                beastSeed,
                beastCritHitRnd,
                attackLocationRnd,
                false
            );

            // emit events
            _eventAttackedBeast(
                adventurer,
                adventurerId,
                IGameEvents.BattleDetails({
                    seed: beastSeed,
                    id: beast.id,
                    beastSpecs: beast.combatSpec,
                    damage: combatResult.totalDamage,
                    criticalHit: isCriticalHit,
                    location: CombatLib.slotToU8(Slot.None)
                })
            );

            _eventAttackedByBeast(adventurer, adventurerId, attackedByBeastDetails);

            // if adventurer is dead
            if (adventurer.health == 0) {
                _processAdventurerDeath(adventurer, adventurerId, beast.id, 0, false);
                return;
            }

            // if the adventurer is still alive and fighting to the death
            if (fightToTheDeath) {
                // attack again
                _attack(
                    adventurer,
                    weaponCombatSpec,
                    adventurerId,
                    levelSeed,
                    beast,
                    beastSeed,
                    true
                );
            }
        }
    }

    /// Beast Attack (Internal)
    /// @notice Handles attacks by a beast on an adventurer
    /// @dev This function determines a random attack location on the adventurer, retrieves armor and specials from that location, processes the beast attack, and deducts the damage from the adventurer's health.
    /// @param adventurer The adventurer being attacked
    /// @param adventurerId The unique identifier of the adventurer
    /// @param beast The beast that is attacking
    /// @param beastSeed The seed associated with the beast
    /// @param criticalHitRnd A random value used to determine whether a critical hit was made
    /// @return Returns a BattleDetails object containing details of the beast's attack, including the seed, beast ID, combat specifications of the beast, total damage dealt, whether a critical hit was made, and the location of the attack on the adventurer.
    function _beastAttack(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        Beast memory beast,
        uint32 beastSeed,
        uint8 criticalHitRnd,
        uint8 attackLocationRnd,
        bool isAmbush
    ) internal view returns (IGameEvents.BattleDetails memory) {
        // beasts attack random location on adventurer
        Slot attackLocation = AdventurerLib.getAttackLocation(attackLocationRnd);

        // get armor at attack location
        ItemLib.Item memory armor = adventurer.equipment.getItemAtSlot(attackLocation);

        // get armor specials
        SpecialPowers memory armorSpecials = LootLib.getSpecials(
            armor.id,
            armor.getGreatness(),
            _getItemSpecialsSeed(adventurerId)
        );

        // process beast attack
        (CombatResult memory combatResult,) = adventurer.defend(
            beast,
            armor,
            armorSpecials,
            attackLocationRnd,
            isAmbush
        );

        // deduct damage taken from adventurer's health
        adventurer.decreaseHealth(combatResult.totalDamage);

        // return beast battle details
        return IGameEvents.BattleDetails({
            seed: beastSeed,
            id: beast.id,
            beastSpecs: beast.combatSpec,
            damage: combatResult.totalDamage,
            criticalHit: combatResult.criticalHitBonus > 0,
            location: CombatLib.slotToU8(attackLocation)
        });
    }

    /// Flee
    /// @notice Handles an attempt by the adventurer to flee from a battle with a beast.
    /// @dev This function is called when the adventurer attempts to flee from a battle with a beast.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A uint64 representing the entropy for the adventurer.
    /// @param beastSeed A uint32 representing the seed for the beast.
    /// @param beast A reference to the beast that the adventurer is attempting to flee from.
    /// @param fleeToTheDeath A bool representing whether to flee until death.
    function _flee(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint64 levelSeed,
        uint32 beastSeed,
        Beast memory beast,
        bool fleeToTheDeath
    ) internal {
        // get randomness for flee and ambush
        (uint8 fleeRnd,,uint8 beastCritHitRnd, uint8 attackLocationRnd) = AdventurerLib.getBattleRandomness(
            adventurer.xp,
            adventurer.battleActionCount,
            levelSeed
        );

        // increment battle action count (ensures each battle action has unique randomness)
        adventurer.incrementBattleActionCount();

        // attempt to flee
        bool fled = BeastLib.attemptFlee(adventurer.getLevel(), adventurer.stats.dexterity, fleeRnd);

        // if adventurer fled
        if (fled) {
            // set beast health to zero to denote adventurer is no longer in battle
            adventurer.beastHealth = 0;

            // set battle action count to zero to reset battle randomness
            adventurer.battleActionCount = 0;

            // increment adventurer xp by one to change adventurer entropy state
            (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(1);

            // emit flee attempt event
            _eventFleeSucceeded(adventurer, adventurerId, beastSeed, beast);

            // check for adventurer level up
            if (adventurer.statUpgradesAvailable != 0) {
                _processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
            }
        } else {
            // if the flee attempt failed, beast counter attacks
            IGameEvents.BattleDetails memory beastBattleDetails = _beastAttack(
                adventurer,
                adventurerId,
                beast,
                beastSeed,
                beastCritHitRnd,
                attackLocationRnd,
                false
            );

            _eventFleeFailed(adventurer, adventurerId, beastSeed, beast);
            _eventAttackedByBeast(adventurer, adventurerId, beastBattleDetails);

            // if player is still alive and elected to flee till death
            if (fleeToTheDeath && adventurer.health != 0) {
                // reattempt flee
                _flee(
                    adventurer,
                    adventurerId,
                    levelSeed,
                    beastSeed,
                    beast,
                    true
                );
            }
        }
    }

    /// Equip Item
    /// @notice Equips a specific item to the adventurer, and if there's an item already equipped in that slot, it's moved to the bag.
    /// @dev This function is called when an item is equipped to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item The primitive item to be equipped.
    /// @return The ID of the item that has been unequipped.
    function _equipItem(
        AdventurerLib.Adventurer memory adventurer,
        BagLib.Bag memory bag,
        uint256 adventurerId,
        ItemLib.Item memory item
    ) internal view returns (uint8) {
        // get the item currently equipped to the slot the item is being equipped to
        Slot slot = LootLib.getSlot(item.id);
        ItemLib.Item memory unequippingItem = adventurer.equipment.getItemAtSlot(slot);

        // if the item exists
        if (unequippingItem.id != 0) {
            // put it into the adventurer's bag
            bag.addItem(unequippingItem);

            // if the item was providing a stat boosts, remove it
            if (unequippingItem.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
                _removeItemStatBoost(adventurer, adventurerId, unequippingItem);
            }
        }

        // equip item
        adventurer.equipment.equip(item);

        // if item being equipped has stat boosts unlocked, apply it to adventurer
        if (item.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            _applyItemStatBoost(adventurer, adventurerId, item);
        }

        // return the item being unequipped for events
        return unequippingItem.id;
    }

    /// Equip Items
    /// @notice Equips items to the adventurer and returns the items that were unequipped as a result.
    /// @dev This function is called when items are equipped to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemsToEquip An array of uint8 representing the items to be equipped.
    /// @param isNewlyPurchased A bool representing whether the items are newly purchased.
    /// @return An array of uint8 representing the items that were unequipped as a result of equipping the items.
    function _equipItems(
        AdventurerLib.Adventurer memory adventurer,
        BagLib.Bag memory bag,
        uint256 adventurerId,
        uint8[] memory itemsToEquip,
        bool isNewlyPurchased
    ) internal view returns (uint8[] memory) {
        // mutable array from returning items that were unequipped as a result of equipping the items
        // TODO: This was converted with changes, review later
        uint8[] memory unequippedItemsTemp = new uint8[](itemsToEquip.length);
        uint16 unequippedItemsCount = 0;

        // for each item we need to equip
        for (uint256 index = 0; index < itemsToEquip.length; index++) {
            // get the item id
            uint8 itemId = itemsToEquip[index];

            // assume we won't need to unequip an item to equip new one
            uint8 unequippedItemId = 0;

            if (isNewlyPurchased) {
                // assert adventurer does not already own the item
                _assertItemNotOwned(adventurer, bag, itemId);

                // create new item, equip it, and record if we need unequipped an item
                ItemLib.Item memory newItem = ItemLib.newItem(itemId);
                unequippedItemId = _equipItem(adventurer, bag, adventurerId, newItem);
            } else {
                // otherwise item is being equipped from bag
                // so remove it from bag, equip it, and record if we need to unequip an item
                ItemLib.Item memory itemFromBag = bag.removeItem(itemId);
                unequippedItemId = _equipItem(adventurer, bag, adventurerId, itemFromBag);
            }

            // if an item was unequipped
            if (unequippedItemId != 0) {
                // add it to our return array so we can emit these in events
                unequippedItemsTemp[unequippedItemsCount++] = unequippedItemId;
            }
        }

        // create a new array to store the items that were unequipped
        uint8[] memory unequippedItems = new uint8[](unequippedItemsCount);
        for (uint256 index = 0; index < unequippedItemsCount; index++) {
            unequippedItems[index] = unequippedItemsTemp[index];
        }

        return unequippedItems;
    }

    /// Drop Items
    /// @notice Drops multiple items from the adventurer's possessions, either from equipment or bag.
    /// @dev This function is called when items are dropped from the adventurer's possessions.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items An array of uint8 representing the items to be dropped.
    function _drop(
        AdventurerLib.Adventurer memory adventurer,
        BagLib.Bag memory bag,
        uint256 adventurerId,
        uint8[] memory items
    ) internal view {
        // for each item
        for (uint256 index = 0; index < items.length; index++) {
            // get and drop item
            uint8 itemId = items[index];

            if (adventurer.equipment.isEquipped(itemId)) {
                ItemLib.Item memory item = adventurer.equipment.getItem(itemId);

                // if the item was providing a stat boosts, remove it
                if (item.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
                    _removeItemStatBoost(adventurer, adventurerId, item);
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

    /// Buy Items
    /// @notice Facilitates the purchase of multiple items and returns the items that were purchased, equipped, and unequipped.
    /// @dev This function is called when the adventurer purchases items.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param statUpgradesAvailable A uint8 representing the number of stat points available to the adventurer.
    /// @param itemsToPurchase An array of ItemPurchase representing the items to be purchased.
    /// @return A tuple containing three arrays: the first contains the items purchased, the second contains the items that were equipped as part of the purchase, and the third contains the items that were unequipped as a result of equipping the newly purchased items.
    function _buyItems(
        AdventurerLib.Adventurer memory adventurer,
        BagLib.Bag memory bag,
        uint256 adventurerId,
        uint8 statUpgradesAvailable,
        ItemPurchase[] memory itemsToPurchase
    ) internal view returns (LootWithPrice[] memory, uint8[] memory, uint8[] memory) {
        uint8[] memory marketInventory = _getMarket(adventurerId, statUpgradesAvailable);

        // mutable array for returning items that need to be equipped as part of this purchase
        uint8[] memory unequippedItems;

        // TODO: This was converted with changes, review later
        uint16 itemsToEquipCount = 0;
        uint8[] memory itemsToEquipTemp = new uint8[](itemsToPurchase.length);

        // iterate over item ids to purchase and store results in purchases array
        LootWithPrice[] memory purchases = new LootWithPrice[](itemsToPurchase.length);

        for (uint32 index = 0; index < itemsToPurchase.length; index++) {
            // get the item
            ItemPurchase memory item = itemsToPurchase[index];

            // assert item is available on market
            _assertItemIsAvailable(marketInventory, item.itemId);

            // buy it and store result in our purchases array for event
            purchases[index] = _buyItem(adventurer, bag, item.itemId);

            // if item is being equipped as part of the purchase
            if (item.equip) {
                // add it to our array of items to equip
                itemsToEquipTemp[itemsToEquipCount++] = item.itemId;
            } else {
                // if it's not being equipped, just add it to bag
                bag.addNewItem(item.itemId);
            }
        }

        // create a new array to store the items to equip
        uint8[] memory itemsToEquip = new uint8[](itemsToEquipCount);
        for (uint32 index = 0; index < itemsToEquipCount; index++) {
            itemsToEquip[index] = itemsToEquipTemp[index];
        }

        // if we have items to equip as part of the purchase
        if (itemsToEquip.length > 0) {
            // equip them and record the items that were unequipped
            unequippedItems = _equipItems(adventurer, bag, adventurerId, itemsToEquip, true);
        }

        return (purchases, itemsToEquip, unequippedItems);
    }

    /// Buy Potions
    /// @notice Processes the purchase of potions for the adventurer and emits an event.
    /// @dev This function is called when the adventurer purchases potions.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param quantity A uint8 representing the number of potions to buy.
    function _buyPotions(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 quantity
    ) internal {
        uint16 cost = adventurer.charismaAdjustedPotionPrice() * quantity;
        uint16 health = AdventurerConstants.POTION_HEALTH_AMOUNT * quantity;

        // assert adventurer has enough gold to buy the potions
        _assertHasEnoughGold(adventurer, cost);

        // assert adventurer is not buying more health than they can use
        _assertNotBuyingExcessHealth(adventurer, health);

        // deduct cost of potions from adventurers gold balance
        adventurer.deductGold(cost);

        // add health to adventurer
        adventurer.increaseHealth(health);

        // emit purchased potions event
        _eventPurchasedPotions(adventurer, adventurerId, quantity, cost, health);
    }

    /// Buy Item
    /// @notice Buys an item with the item price adjusted for adventurer's charisma.
    /// @dev This function is called when the adventurer buys an item.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param itemId A uint8 representing the ID of the item to be purchased.
    /// @return The item that was purchased and its price.
    function _buyItem(
        AdventurerLib.Adventurer memory adventurer,
        BagLib.Bag memory bag,
        uint8 itemId
    ) internal pure returns (LootWithPrice memory) {
        // create an immutable copy of our adventurer to use for validation
        // TODO: Check this one, it may not be a copy of the adventurer
        AdventurerLib.Adventurer memory immutableAdventurer = adventurer;

        // assert adventurer does not already own the item
        _assertItemNotOwned(immutableAdventurer, bag, itemId);

        // assert item is valid
        _assertValidItemId(itemId);

        // get item from item id
        Loot memory item = LootLib.getItem(itemId);

        // get item price
        uint16 baseItemPrice = MarketLib.getPrice(item.tier);

        // get item price after charisma discount
        uint16 charismaAdjustedPrice = AdventurerLib.charismaAdjustedItemPrice(adventurer.stats, baseItemPrice);

        // check adventurer has enough gold to buy the item
        _assertHasEnoughGold(immutableAdventurer, charismaAdjustedPrice);

        // deduct charisma adjusted cost of item from adventurer's gold balance
        adventurer.deductGold(charismaAdjustedPrice);

        // return item with price
        return LootWithPrice({item: item, price: charismaAdjustedPrice});
    }

    function append(uint8[] memory array, uint8 element) internal pure returns (uint8[] memory) {
        uint8[] memory newArray = new uint8[](array.length + 1);
        for (uint256 i = 0; i < array.length; i++) {
            newArray[i] = array[i];
        }
        newArray[array.length] = element;
        return newArray;
    }

    // ------------------------------------------ //
    // ------------ Helper Functions ------------ //
    // ------------------------------------------ //

    /// Load Player Assets
    /// @notice Loads the player's assets and returns the adventurer, levelSeed, and bag.
    /// @dev This function is called when the player's assets are loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
/// @return A tuple containing the adventurer, levelSeed, and bag.
    function _loadPlayerAssets(uint256 adventurerId) internal view returns (AdventurerLib.Adventurer memory, uint64, BagLib.Bag memory) {
        AdventurerLib.Adventurer memory adventurer = _loadAdventurer(adventurerId);
        uint64 levelSeed = _getLevelSeed(adventurerId);
        BagLib.Bag memory bag = _loadBag(adventurerId);
        return (adventurer, levelSeed, bag);
    }

    /// Load Adventurer
    /// @notice Loads the adventurer and returns the adventurer.
    /// @dev This function is called when the adventurer is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer.
    function _loadAdventurer(uint256 adventurerId) internal view returns (AdventurerLib.Adventurer memory) {
        AdventurerLib.Adventurer memory adventurer = _adventurers[adventurerId];
        _applyEquipmentStatBoosts(adventurer, adventurerId);
        _applyLuck(adventurer, adventurerId);
        return adventurer;
    }

    /// Load Adventurer No Boosts
    /// @notice Loads the adventurer and returns the adventurer without boosts.
    /// @dev This function is called when the adventurer is loaded without boosts.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer.
    function _loadAdventurerNoBoosts(uint256 adventurerId) internal view returns (AdventurerLib.Adventurer memory) {
        return _adventurers[adventurerId];
    }

    /// Load Adventurer Name
    /// @notice Loads the adventurer name and returns the adventurer name.
    /// @dev This function is called when the adventurer name is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer name.
    function _loadAdventurerName(uint256 adventurerId) internal view returns (bytes32) {
        return _adventurerName[adventurerId];
    }

    /// Save Adventurer
    /// @notice Saves the adventurer and returns the adventurer.
    /// @dev This function is called when the adventurer is saved.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _saveAdventurer(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId) internal {
        _removeEquipmentStatBoosts(adventurer, adventurerId);
        _adventurers[adventurerId] = adventurer;
    }

    /// Save Adventurer No Boosts
    /// @notice Saves the adventurer without boosts and returns the adventurer.
    /// @dev This function is called when the adventurer is saved without boosts.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _saveAdventurerNoBoosts(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId) internal {
        _adventurers[adventurerId] = adventurer;
    }

    /// Apply Luck
    /// @notice Applies the adventurer's luck to the adventurer.
    /// @dev This function is called when the adventurer's luck is applied.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _applyLuck(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId) internal view {
        BagLib.Bag memory bag = _loadBag(adventurerId);
        adventurer.setLuck(bag);
    }

    /// Load Bag
    /// @notice Loads the bag and returns the bag.
    /// @dev This function is called when the bag is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The bag.
    function _loadBag(uint256 adventurerId) internal view returns (BagLib.Bag memory) {
        return _bags[adventurerId];
    }

    /// Save Bag
    /// @notice Saves the bag and returns the bag.
    /// @dev This function is called when the bag is saved.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param bag A reference to the bag.
    function _saveBag(uint256 adventurerId, BagLib.Bag memory bag) internal {
        _bags[adventurerId] = bag;
    }

    /// Load Adventurer Metadata
    /// @notice Loads the adventurer metadata and returns the adventurer metadata.
    /// @dev This function is called when the adventurer metadata is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer metadata.
    function _loadAdventurerMetadata(uint256 adventurerId) internal view returns (AdventurerMetadata memory) {
        return _adventurerMeta[adventurerId];
    }

    function _getItemSpecialsSeed(uint256 adventurerId) internal view returns (uint16) {
        return _adventurerMeta[adventurerId].itemSpecialsSeed;
    }

    function _setItemSpecialsSeed(
        uint256 adventurerId,
        uint16 itemSpecialsSeed
    ) internal {
        AdventurerMetadata memory adventurerMeta = _loadAdventurerMetadata(adventurerId);
        adventurerMeta.itemSpecialsSeed = itemSpecialsSeed;
        _saveAdventurerMetadata(adventurerId, adventurerMeta);
    }

    /// Apply Item Stat Boost
    /// @notice Applies the item stat boost to the adventurer.
    /// @dev This function is called when the item stat boost is applied to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item A reference to the item.
    function _applyItemStatBoost(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId, ItemLib.Item memory item) internal view {
        uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
        uint8 itemSuffix = LootLib.getSuffix(item.id, itemSpecialsSeed);
        adventurer.stats.applySuffixBoost(itemSuffix);
    }

    /// Remove Item Stat Boost
    /// @notice Removes the item stat boost from the adventurer.
    /// @dev This function is called when the item stat boost is removed from the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item A reference to the item.
    function _removeItemStatBoost(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId, ItemLib.Item memory item) internal view {
        uint8 itemSuffix = LootLib.getSuffix(item.id, _getItemSpecialsSeed(adventurerId));
        adventurer.stats.removeSuffixBoost(itemSuffix);

        // if the adventurer's health is now above the max health due to a change in Vitality
        uint16 maxHealth = AdventurerLib.getMaxHealth(adventurer.stats);
        if (adventurer.health > maxHealth) {
            // lower adventurer's health to max health
            adventurer.health = maxHealth;
        }
    }

    /// Apply Equipment Stat Boosts
    /// @notice Applies the equipment stat boosts to the adventurer.
    /// @dev This function is called when the equipment stat boosts are applied to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _applyEquipmentStatBoosts(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId) internal view {
        if (adventurer.equipment.hasSpecials()) {
            uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
            StatsLib.Stats memory itemStatBoosts = adventurer.equipment.getStatBoosts(itemSpecialsSeed);
            adventurer.stats.applyStats(itemStatBoosts);
        }
    }

    /// Remove Equipment Stat Boosts
    /// @notice Removes the equipment stat boosts from the adventurer.
    /// @dev This function is called when the equipment stat boosts are removed from the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _removeEquipmentStatBoosts(AdventurerLib.Adventurer memory adventurer, uint256 adventurerId) internal view {
        uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
        if (adventurer.equipment.hasSpecials() && itemSpecialsSeed != 0) {
            StatsLib.Stats memory itemStatBoosts = adventurer.equipment.getStatBoosts(itemSpecialsSeed);
            adventurer.stats.removeStats(itemStatBoosts);
        }
    }

    /// Save Adventurer Metadata
    /// @notice Saves the adventurer metadata and returns the adventurer metadata.
    /// @dev This function is called when the adventurer metadata is saved.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param adventurerMeta A reference to the adventurer metadata.
    function _saveAdventurerMetadata(uint256 adventurerId, AdventurerMetadata memory adventurerMeta) internal {
        _adventurerMeta[adventurerId] = adventurerMeta;
    }

    /// Save Adventurer Name
    /// @notice Saves the adventurer name and returns the adventurer name.
    /// @dev This function is called when the adventurer name is saved.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param name A name of the adventurer.
    function _saveAdventurerName(uint256 adventurerId, bytes32 name) internal {
        _adventurerName[adventurerId] = name;
    }

    /// Process Level Up
    /// @notice Processes the level up event and returns the adventurer.
    /// @dev This function is called when the adventurer levels up.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param previousLevel A uint8 representing the previous level of the adventurer.
    /// @param newLevel A uint8 representing the new level of the adventurer.
    function _processLevelUp(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 previousLevel,
        uint8 newLevel
    ) internal {
        uint64 currentLevelSeed = _getLevelSeed(adventurerId);

        // if adventurer is leveling up from the starter beast
        if (previousLevel == 1) {
            // emit leveled up event
            _eventAdventurerLeveledUp(adventurer, adventurerId, previousLevel, newLevel);

            // if the network we're running on supports vrf
            if (_networkSupportsVRF()) {
                // else contract is running on mainnet or sepolia
                // check to see if we have vrf seed for the next level
                if (currentLevelSeed != 0) {
                    // process initial entropy which will reveal starting stats and emit starting market
                    revealStartingStats(adventurer, adventurerId, currentLevelSeed);
                    // emit UpgradesAvailable event
                    _eventUpgradesAvailable(adventurer, adventurerId);
                } else {
                    // if we're leveling up from the starter beast and we don't have starting entropy yet
                    // it may be because we didn't request it due to the player setting the delay_stat_reveal option
                    bool delayStatReveal = _loadAdventurerMetadata(adventurerId).delayStatReveal;
                    if (delayStatReveal) {
                        // if so, request vrf
                        _requestRandomness(uint64(adventurerId), adventurerId, 0);
                    }
                }
            } else {
                // generate local randomness instead of requesting vrf
                processNewLevelSeed(
                    address(this),
                    adventurer,
                    adventurerId,
                    AdventurerLib.getSimpleEntropy(adventurer.xp, adventurerId),
                    0
                );
            }
        } else if (newLevel > previousLevel) {
            // if this is any level up beyond the starter beast
            if (_networkSupportsVRF()) {
                // zero out level seed to freeze game state till vrf comes back
                _setLevelSeed(adventurerId, 0);

                // request new entropy
                _requestRandomness(currentLevelSeed, adventurerId, 0);

                // emit RequestedLevelSeed event to let clients know the contract is fetching new entropy
                _eventRequestedLevelSeed(adventurerId, currentLevelSeed);
            } else {
                // if contract is running on katana, we don't do full vrf, and instead use basic entropy which is hash of adventurer id and xp
                processNewLevelSeed(
                    address(this),
                    adventurer,
                    adventurerId,
                    AdventurerLib.getSimpleEntropy(adventurer.xp, adventurerId),
                    0
                );
            }

            // emit the leveled up event
            _eventAdventurerLeveledUp(adventurer, adventurerId, previousLevel, newLevel);
        }
    }

    function _assertOwnership(uint256 adventurerId) internal view {
        if (erc721.ownerOf(adventurerId) != msg.sender) revert IGameErrors.NotOwnerError();
    }

    function _assertInBattle(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.beastHealth == 0) revert IGameErrors.NotInBattleError();
    }

    function _assertDexterityNotZero(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.stats.dexterity == 0) revert IGameErrors.ZeroDexterityError();
    }

    function _assertNotInBattle(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.beastHealth != 0) revert IGameErrors.ActionNotAllowedDuringBattleError();
    }

    function _assertUpgradesAvailable(uint8 statUpgradesAvailable) internal pure {
        if (statUpgradesAvailable == 0) revert IGameErrors.MarketClosedError();
    }

    function _assertItemNotOwned(AdventurerLib.Adventurer memory adventurer, BagLib.Bag memory bag, uint8 itemId) internal pure {
        (bool bagContains,) = bag.contains(itemId);
        if (adventurer.equipment.isEquipped(itemId) && !bagContains) revert IGameErrors.ItemAlreadyOwnedError();
    }

    function _assertValidItemId(uint8 itemId) internal pure {
        if (itemId <= 0 || itemId > 101) revert IGameErrors.InvalidItemIdError();
    }

    function _assertItemIsAvailable(
        uint8[] memory inventory,
        uint8 itemId
    ) internal pure {
        if (!MarketLib.isItemAvailable(inventory, itemId)) revert IGameErrors.ItemDoesNotExistError();
    }

    function _assertCantFleeStarterBeast(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.getLevel() <= 1) revert IGameErrors.CantFleeStarterBeastError();
    }

    function _assertCantDropDuringStarterBeast(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.getLevel() <= 1) revert IGameErrors.CantDropDuringStarterBeastError();
    }

    function _assertNoStatUpgradesAvailable(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.statUpgradesAvailable != 0) revert IGameErrors.StatUpgradesAvailableError();
    }

    function _assertNotDead(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.health == 0) revert IGameErrors.DeadAdventurerError();
    }

    function _assertIsDead(AdventurerLib.Adventurer memory adventurer) internal pure {
        if (adventurer.health > 0) revert IGameErrors.AdventurerIsAliveError();
    }

    function _isExpired(uint256 adventurerId) internal view returns (bool) {
        uint256 currentTime = block.timestamp;
        uint256 birthDate = _loadAdventurerMetadata(adventurerId).birthDate;
        uint256 expiryTime = birthDate + GameConstants.GAME_EXPIRY_DAYS * GameConstants.SECONDS_IN_DAY;
        return currentTime > expiryTime;
    }

    function _assertValidStarterWeapon(uint8 startingWeapon) internal pure {
        if (!LootLib.isStartingWeapon(startingWeapon)) revert IGameErrors.InvalidStartingWeaponError();
    }

    function _assertZeroLuck(StatsLib.Stats memory stats) internal pure {
        if (stats.luck > 0) revert IGameErrors.NonZeroStartingLuckError();
    }

    function _assertHasEnoughGold(AdventurerLib.Adventurer memory adventurer, uint16 cost) internal pure {
        if (adventurer.gold < cost) revert IGameErrors.NotEnoughGoldError();
    }

    function _assertNotBuyingExcessHealth(AdventurerLib.Adventurer memory adventurer, uint16 purchasedHealth) internal pure {
        uint16 adventurerHealthAfterPotions = adventurer.health + purchasedHealth;
        // assert adventurer is not buying more health than needed
        if (adventurerHealthAfterPotions >= AdventurerLib.getMaxHealth(adventurer.stats) + AdventurerConstants.POTION_HEALTH_AMOUNT)
            revert IGameErrors.HealthFullError();
    }

    function _assertStatBalance(StatsLib.Stats memory statUpgrades, uint8 statUpgradesAvailable) internal pure {
        uint8 statUpgradeCount = statUpgrades.strength
            + statUpgrades.dexterity
            + statUpgrades.vitality
            + statUpgrades.intelligence
            + statUpgrades.wisdom
            + statUpgrades.charisma;

        if (statUpgradesAvailable < statUpgradeCount) {
            revert IGameErrors.InsufficientStatUpgradesError();
        } else if (statUpgradesAvailable > statUpgradeCount) {
            revert IGameErrors.MustUseAllStatsError();
        }
    }

    function _assertValidStatSelection(AdventurerLib.Adventurer memory adventurer, StatsLib.Stats memory statUpgrades) internal pure {
        _assertUpgradesAvailable(adventurer.statUpgradesAvailable);
        _assertStatBalance(statUpgrades, adventurer.statUpgradesAvailable);
        _assertZeroLuck(statUpgrades);
    }

    function _assertEntropySet(uint256 adventurerId) internal view {
        uint64 levelSeed = _getLevelSeed(adventurerId);
        if (levelSeed == 0) revert IGameErrors.LevelSeedNotSetError();
    }

    function _assertNotAwaitingItemSpecials(uint256 adventurerId, AdventurerLib.Adventurer memory adventurer, BagLib.Bag memory bag) internal view {
        // if any of the adventurer's items have specials unlocked
        if (adventurer.equipment.hasSpecials() || bag.hasSpecials()) {
            // assert we have the item specials seed
            uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
            if (itemSpecialsSeed == 0) revert IGameErrors.WaitingForItemSpecialsError();
        }
    }

    function _getMarket(uint256 adventurerId, uint8 statUpgradesAvailable) internal view returns (uint8[] memory) {
        AdventurerLib.Adventurer memory adventurer = _loadAdventurer(adventurerId);

        uint64 marketSeed = _getLevelSeed(adventurerId);
        if (marketSeed == 0) revert IGameErrors.LevelSeedNotSetError();

        uint8 marketSize = MarketLib.getMarketSize(statUpgradesAvailable);
        return MarketLib.getAvailableItems(marketSeed, marketSize);
    }

    function _getPotionPrice(uint256 adventurerId) internal view returns (uint16) {
        return _loadAdventurer(adventurerId).charismaAdjustedPotionPrice();
    }

    function _getItemPrice(uint256 adventurerId, uint8 itemId) internal view returns (uint16) {
        uint16 baseItemPrice = MarketLib.getPrice(LootLib.getTier(itemId));
        return AdventurerLib.charismaAdjustedItemPrice(_loadAdventurer(adventurerId).stats, baseItemPrice);
    }

    function _getAttackingBeast(uint256 adventurerId) internal view returns (Beast memory) {
        // get adventurer
        AdventurerLib.Adventurer memory adventurer = _loadAdventurerNoBoosts(adventurerId);

        // assert adventurer is in battle
        if (adventurer.beastHealth == 0) revert IGameErrors.NotInBattleError();

        if (adventurer.getLevel() > 1) {
            // get adventurer entropy
            uint64 levelSeed = _getLevelSeed(adventurerId);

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

    function _getLevelSeed(uint256 adventurerId) internal view returns (uint64) {
        return _adventurerMeta[adventurerId].levelSeed;
    }

    function _isTopScore(uint16 score) internal view returns (bool) {
        return score > _leaderboard.third.xp;
    }

    function _getOwner(uint256 adventurerId) internal view returns (address) {
        return erc721.ownerOf(adventurerId);
    }

    /// Update Leaderboard
    /// @notice Updates the leaderboard and emits an event.
    /// @dev This function is called when the leaderboard is updated.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param adventurer A reference to the adventurer.
    function _updateLeaderboard(uint256 adventurerId, AdventurerLib.Adventurer memory adventurer) internal {
        Leaderboard memory leaderboard = _leaderboard;

        // create a score struct for the players score
        Score memory playerScore = Score({
            adventurerId: uint64(adventurerId),
            xp: adventurer.xp,
            gold: adventurer.gold
        });

        uint8 playerRank = 0;

        // shift leaderboard based on players placement
        if (playerScore.xp > leaderboard.first.xp) {
            leaderboard.third = leaderboard.second;
            leaderboard.second = leaderboard.first;
            leaderboard.first = playerScore;
            playerRank = 1;
        } else if (playerScore.xp > leaderboard.second.xp) {
            leaderboard.third = leaderboard.second;
            leaderboard.second = playerScore;
            playerRank = 2;
        } else if (playerScore.xp > leaderboard.third.xp) {
            leaderboard.third = playerScore;
            playerRank = 3;
        }

        // store rank at death so this can be used for future onchain fun
        _recordAdventurerRankAtDeath(adventurerId, playerRank);

        // emit new high score event
        _eventNewHighScore(adventurerId, adventurer, playerRank);

        // save leaderboard
        _leaderboard = leaderboard;
    }

    /// Get VRF Max Callback Fee
    /// @notice Gets the maximum VRF callback fee based on the chain ID.
    /// @dev This function is called when the maximum VRF callback fee is needed.
    /// @return A uint128 representing the maximum VRF callback fee.
    function getVrfMaxCallbackFee() internal view returns (uint128) {
        if (block.chainid == GameConstants.MAINNET_CHAIN_ID) {
            return _dollarToWei(GameConstants.VRF_MAX_CALLBACK_MAINNET);
        } else if (block.chainid == GameConstants.SEPOLIA_CHAIN_ID) {
            return _dollarToWei(GameConstants.VRF_MAX_CALLBACK_TESTNET);
        } else {
            revert IGameErrors.VRFIsNotSupportedError();
        }
    }

    // ---------- EVENTS ---------- //
    function _eventRewardDistribution(
        IGameEvents.PlayerReward memory firstPlace,
        IGameEvents.PlayerReward memory secondPlace,
        IGameEvents.PlayerReward memory thirdPlace,
        IGameEvents.ClientReward memory client,
        uint256 dao,
        uint256 pg
    ) internal {
        emit IGameEvents.RewardDistribution(firstPlace, secondPlace, thirdPlace, client, dao, pg);
    }

    function _eventRequestedLevelSeed(
        uint256 adventurerId,
        uint64 seed
    ) internal {
        emit IGameEvents.RequestedLevelSeed(adventurerId, _randomnessContractAddress, seed);
    }

    function _eventReceivedLevelSeed(
        uint256 adventurerId,
        address vrfAddress,
        uint64 requestId
    ) internal {
        uint64 seed = _getLevelSeed(adventurerId);
        emit IGameEvents.ReceivedLevelSeed(adventurerId, vrfAddress, seed, requestId);
    }

    function _eventRequestedItemSpecialsSeed(
        uint256 adventurerId,
        address vrfAddress
    ) internal {
        emit IGameEvents.RequestedItemSpecialsSeed(adventurerId, vrfAddress);
    }

    function _eventReceivedItemSpecialsSeed(
        uint256 adventurerId,
        address vrfAddress,
        uint256 seed,
        uint64 requestId
    ) internal {
        emit IGameEvents.ReceivedItemSpecialsSeed(adventurerId, vrfAddress, seed, requestId);
    }

    function _eventAdventurerUpgraded(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        BagLib.Bag memory bag,
        StatsLib.Stats memory statUpgrades
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });
        emit IGameEvents.AdventurerUpgraded(
            adventurerStateWithBag,
            statUpgrades.strength,
            statUpgrades.dexterity,
            statUpgrades.vitality,
            statUpgrades.intelligence,
            statUpgrades.wisdom,
            statUpgrades.charisma
        );
    }

    function _eventStartGame(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        AdventurerMetadata memory adventurerMeta,
        bytes32 adventurerName,
        address customRenderer
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.StartGame(
            adventurerState,
            adventurerMeta,
            adventurerName,
            customRenderer
        );
    }

    function _eventDiscoveredGold(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint16 amount
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredGold(adventurerState, amount);
    }

    function _eventDiscoveredHealth(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint16 amount
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredHealth(adventurerState, amount);
    }

    function _eventDiscoveredLoot(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 itemId
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredLoot(adventurerState, itemId);
    }

    function _eventObstacleEncounter(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        bool dodged,
        IGameEvents.ObstacleDetails memory obstacleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.ObstacleEvent memory obstacleEvent = IGameEvents.ObstacleEvent({
            adventurerState: adventurerState,
            obstacleDetails: obstacleDetails
        });

        if (dodged) {
            emit IGameEvents.DodgedObstacle(obstacleEvent);
        } else {
            emit IGameEvents.HitByObstacle(obstacleEvent);
        }
    }

    function _eventDiscoveredBeast(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Beast memory beast
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredBeast(adventurerState, seed, beast.id, beast.combatSpec);
    }

    function _eventAttackedBeast(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        IGameEvents.BattleDetails memory beastBattleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AttackedBeast(adventurerState, beastBattleDetails);
    }

    function _eventAttackedByBeast(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        IGameEvents.BattleDetails memory beastBattleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AttackedByBeast(adventurerState, beastBattleDetails);
    }

    function _eventAmbushedByBeast(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        IGameEvents.BattleDetails memory beastBattleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AmbushedByBeast(adventurerState, beastBattleDetails);
    }

    function _eventSlayedBeast(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Beast memory beast,
        uint16 damageDealt,
        bool criticalHit,
        uint16 xpEarnedAdventurer,
        uint16 xpEarnedItems,
        uint16 goldEarned
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.SlayedBeast(
            adventurerState,
            seed,
            beast.id,
            beast.combatSpec,
            damageDealt,
            criticalHit,
            xpEarnedAdventurer,
            xpEarnedItems,
            goldEarned
        );
    }

    function _eventFleeFailed(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Beast memory beast
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.FleeFailed(IGameEvents.FleeEvent(adventurerState, seed, beast.id, beast.combatSpec));
    }

    function _eventFleeSucceeded(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Beast memory beast
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.FleeSucceeded(IGameEvents.FleeEvent(adventurerState, seed, beast.id, beast.combatSpec));
    }

    function _eventEquipmentChanged(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        BagLib.Bag memory bag,
        uint8[] memory equippedItems,
        uint8[] memory baggedItems,
        uint8[] memory droppedItems
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.EquipmentChanged(
            adventurerStateWithBag,
            equippedItems,
            baggedItems,
            droppedItems
        );
    }

    function _eventEquippedItems(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        BagLib.Bag memory bag,
        uint8[] memory equippedItems,
        uint8[] memory unequippedItems
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.EquippedItems(adventurerStateWithBag, equippedItems, unequippedItems);
    }

    function _eventDroppedItems(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        BagLib.Bag memory bag,
        uint8[] memory itemIds
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.DroppedItems(adventurerStateWithBag, itemIds);
    }

    function _eventItemsLeveledUp(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        EquipmentLib.ItemLeveledUp[] memory items
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.ItemsLeveledUp(adventurerState, items);
    }

    function _eventNewHighScore(
        uint256 adventurerId,
        AdventurerLib.Adventurer memory adventurer,
        uint8 rank
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.NewHighScore(adventurerState, rank);
    }

    function _eventAdventurerDied(
        IGameEvents.AdventurerState memory adventurerState,
        IGameEvents.DeathDetails memory deathDetails
    ) internal {
        emit IGameEvents.AdventurerDied(adventurerState, deathDetails);
    }

    function _eventAdventurerLeveledUp(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 previousLevel,
        uint8 newLevel
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AdventurerLeveledUp(adventurerState, previousLevel, newLevel);
    }

    function _eventUpgradesAvailable(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        uint8[] memory items = _getMarket(adventurerId, adventurer.statUpgradesAvailable);
        emit IGameEvents.UpgradesAvailable(adventurerState, items);
    }

    function _eventPurchasedItems(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        BagLib.Bag memory bag,
        LootWithPrice[] memory purchases
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.PurchasedItems(adventurerStateWithBag, purchases);
    }

    function _eventPurchasedPotions(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 quantity,
        uint16 cost,
        uint16 health
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.PurchasedPotions(adventurerState, quantity, cost, health);
    }

    function _getAdventurerState(
        AdventurerLib.Adventurer memory adventurer,
        uint256 adventurerId
    ) internal view returns(IGameEvents.AdventurerState memory) {
        uint64 levelSeed = _getLevelSeed(adventurerId);
        IGameEvents.AdventurerState memory adventurerState = IGameEvents.AdventurerState({
            owner: _getOwner(adventurerId),
            adventurerId: adventurerId,
            levelSeed: levelSeed,
            adventurer: adventurer
        });
        return adventurerState;
    }
}