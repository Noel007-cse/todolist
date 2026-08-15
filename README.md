<div align="center">

<img src="https://img.shields.io/badge/Solidity-Smart%20Contract-363636?style=for-the-badge&logo=solidity&logoColor=white" />
<img src="https://img.shields.io/badge/Web3.js-Ethereum-F16822?style=for-the-badge&logo=ethereum&logoColor=white" />
<img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge" />

<br /><br />

# ⛓️ Ethereum To-Do List

### *Your task list. On-chain. Yours alone.*

**A decentralized to-do list application built on Ethereum — tasks are stored and managed via a Solidity smart contract instead of a traditional server/database.**

[Features](#-features) • [Tech Stack](#-tech-stack) • [Getting Started](#-getting-started) • [Smart Contract](#-smart-contract) • [Roadmap](#-roadmap)

</div>

---

## 🌱 About the Project

Ethereum To-Do List is a Web3 mini project exploring decentralized application (dApp) development. Instead of storing tasks in a conventional database, all task data lives on-chain in a Solidity smart contract, and the frontend interacts with it via Web3.js/MetaMask — making task ownership fully decentralized and censorship-resistant.

---

## ✨ Features

- **On-chain task storage** — tasks are written to and read from a deployed smart contract
- **Wallet-based interaction** — connect via MetaMask to add, view, and complete tasks
- **Decentralized ownership** — no central server holds or controls your task data
- **Transparent transactions** — every task action is a verifiable on-chain transaction

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|------------|
| **Smart Contract** | Solidity |
| **Blockchain Interaction** | Web3.js |
| **Wallet** | MetaMask |



---

## 🚀 Getting Started

### Prerequisites

- Node.js ≥ 18
- [MetaMask](https://metamask.io/) browser extension
- Ganache (for local blockchain) or a testnet faucet account

### 1. Clone the repository

```bash
git clone https://github.com/Noel007-cse/ethereum-todo-list.git
cd ethereum-todo-list
```

### 2. Install dependencies

```bash
npm install
```

### 3. Compile & deploy the smart contract

```bash
npx hardhat compile
npx hardhat run scripts/deploy.js --network localhost
```

> Adjust the command above to match your actual dev framework (Truffle/Hardhat/Remix).

### 4. Update the contract address

Copy the deployed contract address into your frontend config (e.g. `src/config.js`):

```js
export const CONTRACT_ADDRESS = "0xYourDeployedContractAddress";
```

### 5. Run the frontend

```bash
npm start
```

### 6. Connect MetaMask

Point MetaMask to your local network (e.g. `http://127.0.0.1:8545` for Ganache) and connect your wallet in the app.

---

## 📜 Smart Contract

The core contract (`TodoList.sol`) typically exposes:

| Function | Description |
|---|---|
| `createTask(string content)` | Adds a new task to the chain |
| `toggleCompleted(uint taskId)` | Marks a task as complete/incomplete |
| `getTasks()` | Returns all tasks for the caller |

> ⚠️ Replace with your actual contract's function signatures.

---

## 🏗 Architecture

```
ethereum-todo-list/
├── contracts/
│   └── TodoList.sol          # Core smart contract
├── scripts/
│   └── deploy.js             # Deployment script
├── src/
│   ├── components/           # UI — task list, add task form
│   ├── web3/                  # Web3.js provider & contract instance
│   └── config.js              # Contract address & ABI
└── package.json
```

> Update this tree to match your actual folder structure.

---

## 🗺 Roadmap

- [ ] Deploy to a public testnet (Sepolia)
- [ ] Gas optimization for task operations
- [ ] Task categories/priorities on-chain
- [ ] Event-based UI updates (listen to contract events)

---

## 🤝 Contributing

Contributions are welcome! Fork the repo, create a feature branch, and open a pull request.

```bash
git checkout -b feature/your-feature-name
git commit -m "feat: describe your change"
git push origin feature/your-feature-name
```

---

## 📄 License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.

---

<div align="center">

**A to-do list that answers to no server but the blockchain.**

</div>
