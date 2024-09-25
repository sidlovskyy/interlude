# Interlude

## Local setup

### Prerequisites
- Install `docker`

### How to run Web locally
1. Install npm packages: `yarn install`
2. Copy `.env` file for web project: `cp packages/web/.env.example packages/web/.env`
3. Compile smart contracts: `yarn workspace contracts compile`
4. Bring up local EVM node: `docker compose --profile rpc up`. Wait till it starts.
5. Deploy smart contracts: `yarn workspace contracts deploy --network local`. Except contracts deployment it will copy deployed Diamond contract address to web `.env` file and will update Diamond abi in web project.
6. Add local network to MetaMask:
   1. Name: `Interlude Dev`
   2. Url: `http://localhost:8546`
   3. Chain Id: `1337`
   4. Symbol: `ETH`
7. Add EVM account with next private key for local testing: `0x029a482f6f1b98b3a9f7379f983f53d9e19da35c69e8529836fd8170561d0526` or `0x1606b9195c06191ed0dc09dceb471558b4526898547fa9bb8b5cc537ba27cea9`
8. Stop docker and restart with: `docker compose --profile web up`
9. Navigate to: `http://localhost:3000`
10. You should be able to connect wallet mentioned above and start game

### How to run Graph locally

1. Install npm packages: `yarn install`
2. Compile smart contracts: `yarn workspace contracts compile`
3. Bring up local EVM node: `docker compose --profile rpc up`. Wait till it starts.
4. Deploy smart contracts: `yarn workspace contracts deploy --network local`.
5. Put deployed diamond address to `packages/graph/subgraph.yaml` in `source` field.
6. Run all containers `docker compose --profile all up`
7. Compile and deploy subgraph `yarn workspace graph codegen && yarn workspace graph build`
8. Create subgraph locally `yarn workspace graph create-local`
9. Deploy subgraph locally `yarn workspace graph deploy-local`
10. Subgraph should start indexing and you can query it on `http://localhost:8000/subgraphs/name/InterludeSurvivor`

*Please note:*

1. Stopping docker won't erase chain state. Docker volume should be dropper to erase it.
2. It's possible to deploy contracts few times.

## Solidity Tests

First run `forge install` to install foundry dependencies.

To execute tests run: `forge test --gas-report -vv --ffi`.

## Base Commit

Projects is based on:

https://github.com/Provable-Games/loot-survivor/commit/3d1027ccf437a6d822e77f7ce2e6dc7c44a5b52c

commit (some functionality is skipped).
