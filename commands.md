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
  0x69e8dcAfd80201863D55837890a03199cffBa9c4 \
  src/lp-token/proxy/LPTokenProxy.sol:LPTokenProxy
```

```bash
$ forge verify-contract \
  --rpc-url https://testnet-rpc.monad.xyz \
  --verifier sourcify \
  --verifier-url 'https://sourcify-api-monad.blockvision.org' \
  0x892E5FfFC632D5A632F8ee47C1F8E2ec40C0ADea \
  src/lp-token/LPToken.sol:LPToken
```

```bash
$ forge verify-contract \
  --rpc-url https://testnet-rpc.monad.xyz \
  --verifier sourcify \
  --verifier-url 'https://sourcify-api-monad.blockvision.org' \
  0xa7A6b5CB483afCBD816d8A1B4e6683fd619DaE9e \
  src/lp-token/proxy/LPTokenProxyAdmin.sol:LPTokenProxyAdmin
```

```bash
$ cast send $PROXY_ADDRESS "mint(address,uint256)" $MINT_RECIPIENT $MINT_AMOUNT --rpc-url monad_testnet --private-key $PRIVATE_KEY
```

```bash
```