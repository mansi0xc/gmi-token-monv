# LPToken Proxy Deployment Guide

This guide explains how to deploy the upgradeable LPToken contracts to Monad Testnet using Foundry.

## Prerequisites

1. **Install Foundry**: Make sure you have Foundry installed
2. **Monad Testnet Setup**: Get testnet tokens and configure RPC
3. **Private Key**: Have a private key with testnet funds

## Environment Setup

Create a `.env` file in the project root:

```bash
# Private key for deployment (DO NOT commit to version control)
PRIVATE_KEY=your_private_key_here

# Monad Testnet RPC URL
MONAD_TESTNET_RPC_URL=https://testnet1.monad.xyz

# Chain ID for Monad Testnet
CHAIN_ID=41454

# Deployed contract addresses (fill after deployment)
PROXY_ADMIN_ADDRESS=
PROXY_ADDRESS=
IMPLEMENTATION_ADDRESS=
```

## Deployment Steps

### 1. Build the Contracts

```bash
forge build
```

### 2. Deploy to Monad Testnet

```bash
forge script script/DeployLPToken.s.sol:DeployLPTokenScript \
    --rpc-url $MONAD_TESTNET_RPC_URL \
    --private-key $PRIVATE_KEY \
    --broadcast \
    --verify \
    -vvvv
```

### 3. Save Important Addresses

After deployment, save these addresses:
- **Proxy Address**: This is your main contract address (users interact with this)
- **Implementation Address**: The logic contract
- **ProxyAdmin Address**: Used for upgrades

Update your `.env` file with these addresses.

## Contract Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   User/DApp     │───▶│   LPTokenProxy   │───▶│   LPToken       │
│                 │    │   (State)        │    │   (Logic)       │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                              │
                              ▼
                       ┌──────────────────┐
                       │ LPTokenProxyAdmin│
                       │   (Upgrades)     │
                       └──────────────────┘
```

## Upgrading the Contract

When you need to upgrade the implementation:

1. Update the addresses in your `.env` file
2. Run the upgrade script:

```bash
forge script script/UpgradeLPToken.s.sol:UpgradeLPTokenScript \
    --rpc-url $MONAD_TESTNET_RPC_URL \
    --private-key $PRIVATE_KEY \
    --broadcast \
    -vvvv
```

## Interacting with the Contract

Always use the **Proxy Address** for interactions, not the implementation address.

Example using cast:
```bash
# Check token name
cast call $PROXY_ADDRESS "name()" --rpc-url $MONAD_TESTNET_RPC_URL

# Check token symbol  
cast call $PROXY_ADDRESS "symbol()" --rpc-url $MONAD_TESTNET_RPC_URL

# Check owner
cast call $PROXY_ADDRESS "owner()" --rpc-url $MONAD_TESTNET_RPC_URL
```

## Important Notes

1. **Always use Proxy Address**: Users should interact with the proxy, not the implementation
2. **Admin Functions**: Only the ProxyAdmin owner can upgrade contracts
3. **State Preservation**: Upgrades preserve all state in the proxy
4. **Storage Layout**: Be careful with storage layout changes during upgrades

## Security Considerations

1. **Private Key Security**: Never commit private keys to version control
2. **Admin Role**: The ProxyAdmin owner has significant power
3. **Upgrade Testing**: Always test upgrades on testnet first
4. **Storage Collisions**: Avoid storage layout conflicts in upgrades

## Monad Testnet Information

- **Chain ID**: 41454
- **RPC URL**: https://testnet1.monad.xyz
- **Faucet**: [Get testnet tokens here]
- **Explorer**: [Monad testnet explorer URL]
