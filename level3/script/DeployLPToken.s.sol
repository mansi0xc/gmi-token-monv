// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.22;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";

// Import the contracts
import {LPToken} from "../src/lp-token/LPToken.sol";
import {LPTokenProxy} from "../src/lp-token/proxy/LPTokenProxy.sol";
import {LPTokenProxyAdmin} from "../src/lp-token/proxy/LPTokenProxyAdmin.sol";
import {TransparentUpgradeableProxy} from "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol";

contract DeployLPTokenScript is Script {
    // Contract instances
    LPToken public lpTokenImplementation;
    LPTokenProxy public lpTokenProxy;
    LPTokenProxyAdmin public proxyAdmin;
    LPToken public lpToken; // This will be the proxy cast as LPToken for interaction

    // Configuration parameters
    string public constant TOKEN_NAME = "MON-GMI-LP-BOND-L3";
    string public constant TOKEN_SYMBOL = "MON-GMI-L3";
    uint256 public constant MONAD_TESTNET_CHAIN_ID = 10143; // Monad testnet chain ID
    
    function setUp() public {}

    function run() public {
        // Get the deployer's address
        address deployer = vm.addr(vm.envUint("PRIVATE_KEY"));
        console.log("Deploying contracts with address:", deployer);
        console.log("Deployer balance:", deployer.balance);

        // Start broadcasting transactions
        vm.startBroadcast();

        // Step 1: Deploy the implementation contract
        console.log("\n=== Deploying LPToken Implementation ===");
        lpTokenImplementation = new LPToken();
        console.log("LPToken Implementation deployed at:", address(lpTokenImplementation));

        // Step 2: Deploy the ProxyAdmin contract
        console.log("\n=== Deploying ProxyAdmin ===");
        proxyAdmin = new LPTokenProxyAdmin(deployer);
        console.log("ProxyAdmin deployed at:", address(proxyAdmin));
        console.log("ProxyAdmin owner:", proxyAdmin.owner());

        // Step 3: Prepare initialization data
        console.log("\n=== Preparing Initialization Data ===");
        bytes memory initData = abi.encodeWithSelector(
            LPToken.initialize.selector,
            TOKEN_NAME,
            TOKEN_SYMBOL,
            deployer,
            MONAD_TESTNET_CHAIN_ID
        );
        console.log("Initialization data prepared");

        // Step 4: Deploy the proxy contract
        console.log("\n=== Deploying LPToken Proxy ===");
        lpTokenProxy = new LPTokenProxy(
            address(lpTokenImplementation),
            address(proxyAdmin),
            initData
        );
        console.log("LPToken Proxy deployed at:", address(lpTokenProxy));

        // Step 5: Create interface to interact with proxy as LPToken
        lpToken = LPToken(address(lpTokenProxy));
        
        // Verify initialization
        console.log("\n=== Verifying Deployment ===");
        console.log("Token name:", lpToken.name());
        console.log("Token symbol:", lpToken.symbol());
        console.log("Token owner:", lpToken.owner());
        console.log("Chain ID:", lpToken.chainId());
        console.log("Total supply:", lpToken.totalSupply());

        vm.stopBroadcast();

        // Log important addresses for future reference
        console.log("\n=== DEPLOYMENT SUMMARY ===");
        console.log("Implementation Address:", address(lpTokenImplementation));
        console.log("Proxy Admin Address:", address(proxyAdmin));
        console.log("Proxy Address (Main Contract):", address(lpTokenProxy));
        console.log("Token Interface Address:", address(lpToken));
        console.log("\n=== IMPORTANT ===");
        console.log("Use Proxy Address for all interactions:", address(lpTokenProxy));
        console.log("Save these addresses for future upgrades and management");
    }

    // Helper function to upgrade the contract (call this in a separate script)
    function upgrade(address newImplementation) public {
        vm.startBroadcast();
        proxyAdmin.upgrade(TransparentUpgradeableProxy(payable(address(lpTokenProxy))), newImplementation);
        vm.stopBroadcast();
        console.log("Contract upgraded to:", newImplementation);
    }
}
