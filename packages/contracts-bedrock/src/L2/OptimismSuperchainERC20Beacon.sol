// SPDX-License-Identifier: MIT
pragma solidity 0.8.15;

// Libraries
import { Predeploys } from "src/libraries/Predeploys.sol";

// Interfaces
import { IBeacon } from "@openzeppelin/contracts/proxy/beacon/IBeacon.sol";
import { ISemver } from "interfaces/universal/ISemver.sol";

/// @custom:proxied true
/// @custom:predeployed 0x4200000000000000000000000000000000000027
/// @title CARFISuperchainERC20Beacon
/// @notice CARFISuperchainERC20Beacon is the beacon proxy for the CARFISuperchainERC20 implementation.
contract CARFISuperchainERC20Beacon is IBeacon, ISemver {
    /// @notice Semantic version.
    /// @custom:semver 1.0.1
    string public constant version = "1.0.1";

    /// @inheritdoc IBeacon
    function implementation() external pure override returns (address) {
        return Predeploys.CARFI_SUPERCHAIN_ERC20;
    }
}
