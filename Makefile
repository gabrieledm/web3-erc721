# Import '.env' file
-include .env

# Install foundry modules
install:
	forge install foundry-rs/forge-std@v1.9.4 && \
	forge install OpenZeppelin/openzeppelin-contracts@v5.2.0 && \
	forge install cyfrin/foundry-devops@0.2.3

# Remove foundry modules
remove:
	rm -rf lib

format:
	forge fmt

# Build the project
# ; is to write the command in the same line
build :; forge fmt && forge build
build-force :; forge build --force

test-simple:
	forge test
test-verbose:
	forge test -vvvv

coverage:
	forge coverage
coverage-debug:
	forge coverage --report debug > coverage-report.txt

anvil :; anvil

# BasicNFT
deploy-basic-nft-anvil:
	forge script script/DeployBasicNft.s.sol:DeployBasicNft \
    --rpc-url http://localhost:8545 \
    --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
	--broadcast
mint-basic-nft-anvil:
	@forge script script/Interactions.s.sol:MintBasicNft \
    --rpc-url http://localhost:8545 \
    --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
	--broadcast
# The @ is used to suppress the display of the command being executed
deploy-basic-nft-sepolia:
	@forge script script/DeployBasicNft.s.sol:DeployBasicNft \
    --rpc-url $(SEPOLIA_RPC_URL) \
    --account $(SEPOLIA_CAST_ACCOUNT) \
	--broadcast \
    --verify \
    --etherscan-api-key $(ETHERSCAN_API_KEY)
mint-basic-nft-sepolia:
	@forge script script/Interactions.s.sol:MintBasicNft \
    --rpc-url $(SEPOLIA_RPC_URL) \
    --account $(SEPOLIA_CAST_ACCOUNT) \
	--broadcast

# MoodNFT
deploy-mood-nft-anvil:
	forge script script/DeployMoodNft.s.sol:DeployMoodNft \
    --rpc-url http://localhost:8545 \
    --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
	--broadcast
mint-mood-nft-anvil:
	@forge script script/Interactions.s.sol:MintMoodNft \
    --rpc-url http://localhost:8545 \
    --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
	--broadcast
flip-mood-nft-anvil:
	@forge script script/Interactions.s.sol:FlipMoodNft \
    --rpc-url http://localhost:8545 \
    --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
	--broadcast
# The @ is used to suppress the display of the command being executed
deploy-mood-nft-sepolia:
	@forge script script/DeployMoodNft.s.sol:DeployMoodNft \
    --rpc-url $(SEPOLIA_RPC_URL) \
    --account $(SEPOLIA_CAST_ACCOUNT) \
	--broadcast \
    --verify \
    --etherscan-api-key $(ETHERSCAN_API_KEY)
mint-mood-nft-sepolia:
	@forge script script/Interactions.s.sol:MintMoodNft \
    --rpc-url $(SEPOLIA_RPC_URL) \
    --account $(SEPOLIA_CAST_ACCOUNT) \
	--broadcast
