// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.22;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";

// Import the contracts
import {LPToken} from "../src/lp-token/LPToken.sol";
import {LPTokenProxy} from "../src/lp-token/proxy/LPTokenProxy.sol";
import {LPTokenProxyAdmin} from "../src/lp-token/proxy/LPTokenProxyAdmin.sol";
// import {TransparentUpgradeableProxy} from "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol";

contract UpgradeLPTokenScript is Script {
    function setUp() public {}

    function run() public {
        // These addresses should be from your previous deployment
        // Update these with actual deployed addresses
        address proxyAdminAddress = vm.envAddress("PROXY_ADMIN_ADDRESS");
        address proxyAddress = vm.envAddress("PROXY_ADDRESS");
        
        console.log("Proxy Admin Address:", proxyAdminAddress);
        console.log("Proxy Address:", proxyAddress);
        
        vm.startBroadcast();

        // Deploy new implementation
        console.log("\n=== Deploying New Implementation ===");
        LPToken newImplementation = new LPToken();
        console.log("New Implementation deployed at:", address(newImplementation));

        // Get proxy admin instance
        LPTokenProxyAdmin proxyAdmin = LPTokenProxyAdmin(proxyAdminAddress);
        LPTokenProxy proxy = LPTokenProxy(payable(proxyAddress));

        // Verify we have permission to upgrade
        console.log("ProxyAdmin owner:", proxyAdmin.owner());
        console.log("Transaction sender:", msg.sender);

        // Upgrade the proxy to new implementation
        console.log("\n=== Upgrading Proxy ===");
        proxyAdmin.upgrade(proxy, address(newImplementation));
        
        console.log("Upgrade completed successfully!");

        vm.stopBroadcast();

        // Verify the upgrade worked
        console.log("\n=== Verifying Upgrade ===");
        LPToken upgradedToken = LPToken(proxyAddress);
        console.log("Token name:", upgradedToken.name());
        console.log("Token symbol:", upgradedToken.symbol());
        console.log("Implementation address from token:", upgradedToken.impl());
    }
}
