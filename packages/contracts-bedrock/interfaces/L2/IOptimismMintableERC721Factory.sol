// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ICARFIMintableERC721Factory {
    event CARFIMintableERC721Created(address indexed localToken, address indexed remoteToken, address deployer);

    function BRIDGE() external view returns (address);
    function REMOTE_CHAIN_ID() external view returns (uint256);
    function bridge() external view returns (address);
    function createCARFIMintableERC721(
        address _remoteToken,
        string memory _name,
        string memory _symbol
    )
        external
        returns (address);
    function isCARFIMintableERC721(address) external view returns (bool);
    function remoteChainID() external view returns (uint256);
    function version() external view returns (string memory);

    function __constructor__(address _bridge, uint256 _remoteChainId) external;
}
