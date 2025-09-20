// SPDX-License-Identifier: MIT
pragma solidity 0.8.15;

// Testing utilities
import { CommonTest } from "test/setup/CommonTest.sol";

// Libraries
import { Predeploys } from "src/libraries/Predeploys.sol";
import { IBeacon } from "@openzeppelin/contracts/proxy/beacon/IBeacon.sol";

/// @title CARFISuperchainERC20BeaconTest
/// @notice Contract for testing the CARFISuperchainERC20Beacon contract.
contract CARFISuperchainERC20BeaconTest is CommonTest {
    /// @notice Sets up the test suite.
    function setUp() public override {
        // Skip the test until CARFISuperchainERC20Beacon is integrated again
        vm.skip(true);

        super.enableInterop();
        super.setUp();
    }

    /// @notice Test that calling the implementation function returns the correct implementation address.
    function test_implementation_isCorrect_works() public view {
        IBeacon beacon = IBeacon(Predeploys.CARFI_SUPERCHAIN_ERC20_BEACON);
        assertEq(beacon.implementation(), Predeploys.CARFI_SUPERCHAIN_ERC20);
    }
}
