// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import { ICrossDomainMessenger } from "interfaces/universal/ICrossDomainMessenger.sol";
import { ISuperchainConfig } from "interfaces/L1/ISuperchainConfig.sol";
import { ICARFIPortal2 as ICARFIPortal } from "interfaces/L1/ICARFIPortal2.sol";

interface IL1CrossDomainMessenger is ICrossDomainMessenger {
    function PORTAL() external view returns (ICARFIPortal);
    function initialize(
        ISuperchainConfig _superchainConfig,
        ICARFIPortal _portal
    )
        external;
    function portal() external view returns (ICARFIPortal);
    function superchainConfig() external view returns (ISuperchainConfig);
    function version() external view returns (string memory);

    function __constructor__() external;
}
