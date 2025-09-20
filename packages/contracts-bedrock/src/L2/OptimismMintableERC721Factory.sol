// SPDX-License-Identifier: MIT
pragma solidity 0.8.15;

// Contracts
import { CARFIMintableERC721 } from "src/L2/CARFIMintableERC721.sol";

// Interfaces
import { ISemver } from "interfaces/universal/ISemver.sol";

/// @custom:proxied true
/// @custom:predeploy 0x4200000000000000000000000000000000000017
/// @title CARFIMintableERC721Factory
/// @notice Factory contract for creating CARFIMintableERC721 contracts.
contract CARFIMintableERC721Factory is ISemver {
    /// @custom:legacy true
    /// @notice Address of the ERC721 bridge on this network.
    address public immutable BRIDGE;

    /// @custom:legacy true
    /// @notice Chain ID for the remote network.
    uint256 public immutable REMOTE_CHAIN_ID;

    /// @notice Tracks addresses created by this factory.
    mapping(address => bool) public isCARFIMintableERC721;

    /// @notice Emitted whenever a new CARFIMintableERC721 contract is created.
    /// @param localToken  Address of the token on the this domain.
    /// @param remoteToken Address of the token on the remote domain.
    /// @param deployer    Address of the initiator of the deployment
    event CARFIMintableERC721Created(address indexed localToken, address indexed remoteToken, address deployer);

    /// @notice Semantic version.
    /// @custom:semver 1.4.2
    string public constant version = "1.4.2";

    /// @notice The semver MUST be bumped any time that there is a change in
    ///         the CARFIMintableERC721 token contract since this contract
    ///         is responsible for deploying CARFIMintableERC721 contracts.
    /// @param _bridge Address of the ERC721 bridge on this network.
    /// @param _remoteChainId Chain ID for the remote network.
    constructor(address _bridge, uint256 _remoteChainId) {
        BRIDGE = _bridge;
        REMOTE_CHAIN_ID = _remoteChainId;
    }

    /// @notice Address of the ERC721 bridge on this network.
    function bridge() external view returns (address) {
        return BRIDGE;
    }

    /// @notice Chain ID for the remote network.
    function remoteChainID() external view returns (uint256) {
        return REMOTE_CHAIN_ID;
    }

    /// @notice Creates an instance of the standard ERC721.
    /// @param _remoteToken Address of the corresponding token on the other domain.
    /// @param _name        ERC721 name.
    /// @param _symbol      ERC721 symbol.
    function createCARFIMintableERC721(
        address _remoteToken,
        string memory _name,
        string memory _symbol
    )
        external
        returns (address)
    {
        require(_remoteToken != address(0), "CARFIMintableERC721Factory: L1 token address cannot be address(0)");

        bytes32 salt = keccak256(abi.encode(_remoteToken, _name, _symbol));
        address localToken =
            address(new CARFIMintableERC721{ salt: salt }(BRIDGE, REMOTE_CHAIN_ID, _remoteToken, _name, _symbol));

        isCARFIMintableERC721[localToken] = true;
        emit CARFIMintableERC721Created(localToken, _remoteToken, msg.sender);

        return localToken;
    }
}
