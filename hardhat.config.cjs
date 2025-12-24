require("dotenv").config();
require("@nomiclabs/hardhat-ethers");

module.exports = {
  solidity: "0.8.20",
  networks: {
    amoy: {
      url: process.env.RPC_URL,
      accounts: [process.env.BACKEND_PRIVATE_KEY].filter(Boolean),
      chainId: 80002
    }
  }
};
