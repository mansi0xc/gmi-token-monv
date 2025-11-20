```bash
$ forge script script/DeployLPToken.s.sol:DeployLPTokenScript \
    --rpc-url monad_testnet \
    --private-key $PRIVATE_KEY \
    --broadcast \
    -vvv
```

```bash
$ forge verify-contract \
  --rpc-url https://testnet-rpc.monad.xyz \
  --verifier sourcify \
  --verifier-url 'https://sourcify-api-monad.blockvision.org' \
  0xf965D3962A5e78E184717a7fa43948855d609B8D \
  src/lp-token/proxy/LPTokenProxy.sol:LPTokenProxy
```

```bash
$ forge verify-contract \
  --rpc-url https://testnet-rpc.monad.xyz \
  --verifier sourcify \
  --verifier-url 'https://sourcify-api-monad.blockvision.org' \
  0x886bB1cf5AE46a8d527D36ebccFb3De857Eaf7CB \
  src/lp-token/LPToken.sol:LPToken
```

```bash
$ forge verify-contract \
  --rpc-url https://testnet-rpc.monad.xyz \
  --verifier sourcify \
  --verifier-url 'https://sourcify-api-monad.blockvision.org' \
  0x313cC07d337099698eA3F4b46eB81f26D1F0d373 \
  src/lp-token/proxy/LPTokenProxyAdmin.sol:LPTokenProxyAdmin
```

```bash
$ cast send $PROXY_ADDRESS "mint(address,uint256)" $MINT_RECIPIENT $MINT_AMOUNT --rpc-url monad_testnet --private-key $PRIVATE_KEY
```

```bash
cast send $PROXY_ADDRESS \
    "transferOwnership(address)" \
    $NEW_OWNER_ADDRESS \
    --rpc-url $MONAD_TESTNET_RPC_URL \
    --private-key $PRIVATE_KEY
```

```bash

cast send $PROXY_ADMIN_ADDRESS \
    "transferOwnership(address)" \
    $NEW_OWNER_ADDRESS \
    --rpc-url $MONAD_TESTNET_RPC_URL \
    --private-key $PRIVATE_KEY
```

```bash
echo "=== NEW OWNERSHIP ==="
echo "Token Contract Owner:"
cast call $PROXY_ADDRESS "owner()" --rpc-url $MONAD_TESTNET_RPC_URL

echo "ProxyAdmin Owner:"
cast call $PROXY_ADMIN_ADDRESS "owner()" --rpc-url $MONAD_TESTNET_RPC_URL

echo "Expected Owner: $NEW_OWNER_ADDRESS"
```

```bash
```

.env file:
PRIVATE_KEY=
MINT_RECIPIENT=
MINT_AMOUNT=

# Monad Testnet RPC URL
MONAD_TESTNET_RPC_URL=https://testnet-rpc.monad.xyz

# Deployed contract addresses
PROXY_ADMIN_ADDRESS=
PROXY_ADDRESS=
IMPLEMENTATION_ADDRESS=

# New owner address
NEW_OWNER_ADDRESS=