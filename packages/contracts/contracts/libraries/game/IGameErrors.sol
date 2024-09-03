// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IGameErrors {
    error NotEnoughGoldError();
    error ItemDoesNotExistError();
    error MarketClosedError();
    error NotOwnerError();
    error ItemNotInBagError();
    error InvalidStartingWeaponError();
    error StatPointNotAvailableError();
    error NotInBattleError();
    error ActionNotAllowedDuringBattleError();
    error CantFleeStarterBeastError();
    error CantDropDuringStarterBeastError();
    error StatUpgradesAvailableError();
    error BlockNumberError();
    error DeadAdventurerError();
    error AdventurerIsAliveError();
    error HealthFullError();
    error AdventurerNotExpiredError();
    error GameExpiredError();
    error OneExplorePerBlockError();
    error InsufficientStatUpgradesError();
    error TooManyItemsError();
    error ItemAlreadyOwnedError();
    error AdventurerDoesntOwnItemError();
    error ZeroDexterityError();
    error WrongNumStartingStatsError();
    error MustUseAllStatsError();
    error NoItemsError();
    error NonZeroStartingLuckError();
    error RateLimitExceededError();
    error NotOnLeaderboardError();
    error TimeNotReachedError();
    error CannotPlayWithTokenError();
    error NotOwnerOfTokenError();
    error MaPeriodLessThanWeekError();
    error TerminalTimeReachedError();
    error StartingEntropyAlreadySetError();
    error StartingEntropyZeroError();
    error GameAlreadyStartedError();
    error StartingEntropyIsValidError();
    error ValidBlockHashUnavailableError();
    error LevelSeedNotSetError();
    error WaitingForItemSpecialsError();
    error FetchingEthPriceError();
    error ObituaryAlreadySetError();
    error ObituaryWindowClosedError();
    error InvalidItemIdError();
    error ItemSpecialsUnavailableError();
    error InvalidItemError();
    error ItemNotOwnedByAdventurerError();

    error VRFIsNotSupportedError();
    error CallerIsNotVRFContractError();
    error VRFRequestorInvalidError();
    error PriceFetchingError();
}