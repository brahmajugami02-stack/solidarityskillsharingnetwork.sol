# Solidarity Skill Sharing Network 🤝

A decentralized skill-sharing platform built on blockchain technology that enables communities to teach and learn from each other using a time-credit system.

## Table of Contents
- [Overview](#overview)
- [Features](#features)
- [Smart Contract Functions](#smart-contract-functions)
- [Getting Started](#getting-started)
- [Installation](#installation)
- [Usage](#usage)
- [Testing](#testing)
- [Deployment](#deployment)
- [Contributing](#contributing)
- [License](#license)

## Overview

The Solidarity Skill Sharing Network is a decentralized application (DApp) that creates a peer-to-peer learning ecosystem. Users can register skills they want to teach and book sessions to learn from others. The platform uses a time-credit system where teaching skills earns credits that can be spent on learning new skills, promoting equitable knowledge exchange.

### Key Principles
- **Solidarity**: Everyone has something valuable to teach and something new to learn
- **Equity**: Time-based credit system ensures fair exchange regardless of skill type
- **Community**: Builds stronger communities through knowledge sharing
- **Decentralization**: No central authority controls the network

## Features

- **Skill Registration**: Users can register skills they want to teach
- **Session Booking**: Learners can book sessions with skill teachers
- **Time Credits System**: Earn credits by teaching, spend credits by learning
- **Session Management**: Complete sessions and automatically transfer credits
- **User Profiles**: Track skills offered and learning sessions
- **Initial Credits**: New users receive starter credits to begin participating

## Smart Contract Functions

### Core Functions

#### 1. `registerSkill(string skillName, string description, uint256 timeCredits)`
- Register a new skill you can teach
- Set the credit cost per session
- New users automatically receive 10 initial credits

#### 2. `bookSession(uint256 skillId, uint256 scheduledTime)`
- Book a learning session with a skill teacher
- Requires sufficient credit balance
- Cannot book your own skills

#### 3. `completeSession(uint256 sessionId)`
- Mark a session as complete (teacher only)
- Automatically transfers credits from learner to teacher
- Must be called after scheduled time

#### 4. `getUserSkills(address user)`
- View all skills registered by a user
- Returns array of skill IDs

#### 5. `getUserSessions(address user)`
- View all sessions involving a user
- Returns array of session IDs

### View Functions
- `getCreditBalance(address user)`: Check user's credit balance
- `getSkillDetails(uint256 skillId)`: Get detailed skill information

## Getting Started

### Prerequisites
- Node.js (v16 or higher)
- npm or yarn
- MetaMask or compatible Web3 wallet
- Hardhat development environment

### Installation

1. Clone the repository:
```bash
git clone https://github.com/solidarity-network/skill-sharing-dapp.git
cd skill-sharing-dapp
```

2. Install dependencies:
```bash
npm install
```

3. Create environment file:
```bash
cp .env.example .env
# Add your private keys and network URLs
```

4. Compile contracts:
```bash
npx hardhat compile
```

## Usage

### For Teachers

1. **Register Your Skill**:
   ```javascript
   await contract.registerSkill("Web Development", "Learn HTML, CSS, and JavaScript basics", 5);
   ```

2. **Complete Sessions**:
   ```javascript
   await contract.completeSession(sessionId);
   ```

### For Learners

1. **Book a Session**:
   ```javascript
   await contract.bookSession(skillId, scheduledTimestamp);
   ```

2. **Check Your Credits**:
   ```javascript
   const balance = await contract.getCreditBalance(yourAddress);
   ```

### Example Flow

1. Alice registers "Cooking Italian Cuisine" skill for 3 credits
2. Bob books a session with Alice for tomorrow at 2 PM
3. After the session, Alice calls `completeSession()`
4. Bob's credits decrease by 3, Alice's credits increase by 3
5. Bob can now teach something else or book another session

## Testing

Run the test suite:
```bash
npx hardhat test
```

Run coverage report:
```bash
npx hardhat coverage
```

### Sample Test Scenarios
- New user registration and initial credits
- Skill registration validation
- Session booking with insufficient credits
- Session completion and credit transfer
- Edge cases and security checks

## Deployment

### Local Development
```bash
npx hardhat node
npx hardhat run scripts/deploy.js --network localhost
```

### Testnet Deployment
```bash
# Deploy to Goerli testnet
npx hardhat run scripts/deploy.js --network goerli

# Verify contract
npx hardhat verify --network goerli DEPLOYED_CONTRACT_ADDRESS
```

### Mainnet Deployment
```bash
npx hardhat run scripts/deploy.js --network mainnet
```

## Contract Architecture

### Data Structures

**Skill Struct**:
- ID, teacher address, name, description
- Time credits required, active status, creation time

**Session Struct**:
- ID, skill ID, teacher/learner addresses
- Scheduled time, completion status, credits awarded

### Security Features
- Input validation on all functions
- Access control for session completion
- Prevention of self-booking
- Credit balance checks before booking

## Gas Optimization

- Efficient data structures using mappings
- Minimal storage operations
- Event emission for off-chain indexing
- Batch operations where possible

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines
- Write comprehensive tests for new features
- Follow Solidity style guide
- Add documentation for public functions
- Ensure gas efficiency

## Roadmap

- [ ] Reputation system for teachers
- [ ] Skill categories and search functionality
- [ ] Group learning sessions
- [ ] Integration with video calling platforms
- [ ] Mobile app development
- [ ] Multi-language support

## Community

- **Discord**: [Join our community](https://discord.gg/solidarity-network)
- **Twitter**: [@SolidaritySkills](https://twitter.com/solidarityskills)
- **Forum**: [community.solidarity-network.org](https://community.solidarity-network.org)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Inspired by time banking and community exchange systems
- Built with OpenZeppelin security standards
- Thanks to all community contributors

---

**Together we learn, together we grow** 🌱
contract addres:0xd1dB5EDf12F8634101c10BB8EFA10dfe188e6Bb8
<img width="1339" height="647" alt="image" src="https://github.com/user-attachments/assets/4a600cf1-d0f1-49db-87b4-b4b340045e79" />
