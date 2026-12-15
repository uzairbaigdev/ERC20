# Uzair Token (UZR)

A fixed-supply ERC-20 token built with Solidity 0.8.20, Foundry, and OpenZeppelin Contracts.

## Token details

- Name: Uzair Token
- Symbol: UZR
- Decimals: 18
- Initial supply: 1,000,000 UZR, minted to the deployer
- No additional mint function is provided.

## Install dependencies

```sh
git submodule update --init --recursive
```

## Build and test

```sh
forge build
forge test
```

## Deploy locally

Start Anvil in one terminal:

```sh
anvil
```

In a second terminal, deploy using an Anvil account private key:

```sh
forge script script/DeployUzairToken.s.sol:DeployUzairToken --rpc-url http://127.0.0.1:8545 --private-key <ANVIL_PRIVATE_KEY> --broadcast
```

Use the deployed contract address in Cast commands:

```sh
cast call <TOKEN_ADDRESS> "name()(string)" --rpc-url http://127.0.0.1:8545
cast call <TOKEN_ADDRESS> "symbol()(string)" --rpc-url http://127.0.0.1:8545
cast call <TOKEN_ADDRESS> "totalSupply()(uint256)" --rpc-url http://127.0.0.1:8545
cast call <TOKEN_ADDRESS> "balanceOf(address)(uint256)" <ACCOUNT_ADDRESS> --rpc-url http://127.0.0.1:8545
cast send <TOKEN_ADDRESS> "transfer(address,uint256)" <RECIPIENT> 1000000000000000000 --rpc-url http://127.0.0.1:8545 --private-key <ANVIL_PRIVATE_KEY>
```
