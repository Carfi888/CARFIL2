// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import { ICARFIERC20Factory } from "interfaces/L2/ICARFIERC20Factory.sol";
import { ISemver } from "interfaces/universal/ISemver.sol";

/// @title ICARFISuperchainERC20Factory
/// @notice Interface for the CARFISuperchainERC20Factory contract
interface ICARFISuperchainERC20Factory is ICARFIERC20Factory, ISemver {
    event CARFISuperchainERC20Created(
        address indexed superchainToken, address indexed remoteToken, address deployer
    );

    function deploy(
        address _remoteToken,
        string memory _name,
        string memory _symbol,
        uint8 _decimals
    )
        external
        returns (address superchainERC20_);

    function __constructor__() external;
}
