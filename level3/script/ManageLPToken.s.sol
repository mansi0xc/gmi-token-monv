// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.22;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {LPToken} from "../src/lp-token/LPToken.sol";

contract ManageLPTokenScript is Script {
    LPToken public lpToken;
    
    function setUp() public {
        // Load the proxy address from environment
        address proxyAddress = vm.envAddress("PROXY_ADDRESS");
        lpToken = LPToken(proxyAddress);
    }

    // Add a minter to the contract
    function addMinter() public {
        address newMinter = vm.envAddress("NEW_MINTER_ADDRESS");
        
        vm.startBroadcast();
        lpToken.updateMinter(newMinter, true);
        vm.stopBroadcast();
        
        console.log("Added minter:", newMinter);
        console.log("Is minter:", lpToken.minters(newMinter));
    }

    // Remove a minter from the contract
    function removeMinter() public {
        address minterToRemove = vm.envAddress("MINTER_TO_REMOVE_ADDRESS");
        
        vm.startBroadcast();
        lpToken.updateMinter(minterToRemove, false);
        vm.stopBroadcast();
        
        console.log("Removed minter:", minterToRemove);
        console.log("Is minter:", lpToken.minters(minterToRemove));
    }

    // Mint tokens (only callable by minters or owner)
    function mintTokens() public {
        address recipient = vm.envAddress("MINT_RECIPIENT");
        uint256 amount = vm.envUint("MINT_AMOUNT");
        
        vm.startBroadcast();
        lpToken.mint(recipient, amount);
        vm.stopBroadcast();
        
        console.log("Minted", amount, "tokens to", recipient);
        console.log("New balance:", lpToken.balanceOf(recipient));
    }

    // Burn tokens (only callable by minters or owner)
    function burnTokens() public {
        address account = vm.envAddress("BURN_ACCOUNT");
        uint256 amount = vm.envUint("BURN_AMOUNT");
        
        vm.startBroadcast();
        lpToken.burn(account, amount);
        vm.stopBroadcast();
        
        console.log("Burned", amount, "tokens from", account);
        console.log("New balance:", lpToken.balanceOf(account));
    }

    // Pause the contract
    function pauseContract() public {
        vm.startBroadcast();
        lpToken.pause();
        vm.stopBroadcast();
        
        console.log("Contract paused:", lpToken.paused());
    }

    // Unpause the contract
    function unpauseContract() public {
        vm.startBroadcast();
        lpToken.unpause();
        vm.stopBroadcast();
        
        console.log("Contract paused:", lpToken.paused());
    }

    // Get contract status
    function getStatus() public view {
        console.log("=== LP Token Status ===");
        console.log("Name:", lpToken.name());
        console.log("Symbol:", lpToken.symbol());
        console.log("Total Supply:", lpToken.totalSupply());
        console.log("Owner:", lpToken.owner());
        console.log("Chain ID:", lpToken.chainId());
        console.log("Paused:", lpToken.paused());
        console.log("Implementation:", lpToken.impl());
    }
}
