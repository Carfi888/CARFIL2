// SPDX-License-Identifier: MIT
pragma solidity 0.8.15;

import { CommonTest } from "test/setup/CommonTest.sol";
import { CARFIMintableERC721 } from "src/L2/CARFIMintableERC721.sol";
import { CARFIMintableERC721Factory } from "src/L2/CARFIMintableERC721Factory.sol";

contract CARFIMintableERC721Factory_Test is CommonTest {
    event CARFIMintableERC721Created(address indexed localToken, address indexed remoteToken, address deployer);

    function test_constructor_succeeds() external view {
        assertEq(l2CARFIMintableERC721Factory.BRIDGE(), address(l2ERC721Bridge));
        assertEq(l2CARFIMintableERC721Factory.bridge(), address(l2ERC721Bridge));
        assertEq(l2CARFIMintableERC721Factory.REMOTE_CHAIN_ID(), deploy.cfg().l1ChainID());
        assertEq(l2CARFIMintableERC721Factory.remoteChainID(), deploy.cfg().l1ChainID());
    }

    function test_createCARFIMintableERC721_succeeds() external {
        address remote = address(1234);
        address local = calculateTokenAddress(address(1234), "L2Token", "L2T");

        // Expect a token creation event.
        vm.expectEmit(address(l2CARFIMintableERC721Factory));
        emit CARFIMintableERC721Created(local, remote, alice);

        // Create the token.
        vm.prank(alice);
        CARFIMintableERC721 created = CARFIMintableERC721(
            l2CARFIMintableERC721Factory.createCARFIMintableERC721(remote, "L2Token", "L2T")
        );

        // Token address should be correct.
        assertEq(address(created), local);

        // Should be marked as created by the factory.
        assertTrue(l2CARFIMintableERC721Factory.isCARFIMintableERC721(address(created)));

        // Token should've been constructed correctly.
        assertEq(created.name(), "L2Token");
        assertEq(created.symbol(), "L2T");
        assertEq(created.REMOTE_TOKEN(), remote);
        assertEq(created.BRIDGE(), address(l2ERC721Bridge));
        assertEq(created.REMOTE_CHAIN_ID(), deploy.cfg().l1ChainID());
    }

    function test_createCARFIMintableERC721_sameTwice_reverts() external {
        address remote = address(1234);

        vm.prank(alice);
        l2CARFIMintableERC721Factory.createCARFIMintableERC721(remote, "L2Token", "L2T");

        vm.expectRevert(bytes(""));

        vm.prank(alice);
        l2CARFIMintableERC721Factory.createCARFIMintableERC721(remote, "L2Token", "L2T");
    }

    function test_createCARFIMintableERC721_zeroRemoteToken_reverts() external {
        // Try to create a token with a zero remote token address.
        vm.expectRevert("CARFIMintableERC721Factory: L1 token address cannot be address(0)");
        l2CARFIMintableERC721Factory.createCARFIMintableERC721(address(0), "L2Token", "L2T");
    }

    function calculateTokenAddress(
        address _remote,
        string memory _name,
        string memory _symbol
    )
        internal
        view
        returns (address)
    {
        bytes memory constructorArgs =
            abi.encode(address(l2ERC721Bridge), deploy.cfg().l1ChainID(), _remote, _name, _symbol);
        bytes memory bytecode = abi.encodePacked(type(CARFIMintableERC721).creationCode, constructorArgs);
        bytes32 salt = keccak256(abi.encode(_remote, _name, _symbol));
        bytes32 hash = keccak256(
            abi.encodePacked(bytes1(0xff), address(l2CARFIMintableERC721Factory), salt, keccak256(bytecode))
        );
        return address(uint160(uint256(hash)));
    }
}
