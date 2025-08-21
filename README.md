# ProtoTrust

> Bitcoin-Secured Social Staking & Reputation Engine

[![Clarity Version](https://img.shields.io/badge/Clarity-3.0-blue.svg)](https://docs.stacks.co/clarity)
[![License](https://img.shields.io/badge/License-ISC-green.svg)](LICENSE)
[![Tests](https://img.shields.io/badge/Tests-Vitest-yellow.svg)](https://vitest.dev/)

## Overview

ProtoTrust is a decentralized reputation and content monetization protocol that transforms social interactions into measurable economic value. Built on Stacks and secured by Bitcoin, the protocol enables users to stake to participate, publish content with economic backing, vote with weighted influence, and earn BTC-denominated rewards based on community consensus.

## Key Features

### 🔒 **Stake-to-Participate**

Users must stake tokens to publish or vote, aligning incentives with accountability and preventing spam.

### 💰 **Trust as Currency**

Reputation scores evolve dynamically through actions, interactions, and peer validation, creating a merit-based economy.

### 🎯 **Reward Distribution**

BTC-backed pools distribute rewards to creators and validators based on quality signals and community consensus.

### 🌐 **Social Graph**

Following, voting, and reputation histories form a transparent trust network with verifiable interactions.

### ⚙️ **Admin Controls**

Configurable parameters, emergency safeguards, and user verification ensure adaptable governance.

## Architecture

### Core Components

#### User Management

- **Registration**: Users register and start with a base reputation score
- **Staking**: Minimum stake required for participation
- **Verification**: Admin-controlled verification system
- **Reputation Tracking**: Dynamic reputation scores with historical tracking

#### Content System

- **Content Creation**: Stake-backed content publishing with metadata
- **Quality Scoring**: Community-driven content quality assessment
- **Reward Distribution**: Merit-based reward allocation
- **Category Management**: Organized content taxonomy

#### Voting Mechanism

- **Weighted Voting**: Votes weighted by reputation and stake amount
- **Anti-Gaming**: Prevention of self-voting and duplicate votes
- **Reputation Impact**: Voting affects both creator and voter reputation

#### Social Features

- **Following System**: Build trust networks through following relationships
- **Reputation History**: Transparent tracking of reputation changes
- **Trust Scoring**: Composite trust scores based on multiple factors

## Smart Contract Functions

### Public Functions

#### User Management

```clarity
(register-user)
(stake-tokens (amount uint))
(unstake-tokens (amount uint))
(follow-user (user-to-follow principal))
(unfollow-user (user-to-unfollow principal))
```

#### Content Operations

```clarity
(create-content (content-hash (string-ascii 64)) (title (string-utf8 100)) (category (string-ascii 20)) (stake-backing uint))
(vote-content (content-id uint) (vote-positive bool))
(claim-content-rewards (content-id uint))
```

#### Economic Functions

```clarity
(add-to-reward-pool (amount uint))
```

#### Admin Functions

```clarity
(set-contract-enabled (enabled bool))
(set-min-stake-amount (amount uint))
(verify-user (user principal))
(emergency-withdraw (amount uint))
```

### Read-Only Functions

#### Information Retrieval

```clarity
(get-contract-info)
(get-user-profile (user principal))
(get-user-reputation (user principal))
(get-content-details (content-id uint))
(get-vote-details (content-id uint) (voter principal))
(is-following (follower principal) (following principal))
```

#### Calculations

```clarity
(calculate-content-quality (content-id uint))
(calculate-trust-score (user principal))
```

## Data Structures

### User Profile

```clarity
{
  reputation-score: uint,
  total-content: uint,
  total-earnings: uint,
  stake-amount: uint,
  last-action-block: uint,
  verified: bool,
  join-block: uint
}
```

### Content Record

```clarity
{
  creator: principal,
  content-hash: (string-ascii 64),
  title: (string-utf8 100),
  category: (string-ascii 20),
  timestamp: uint,
  total-votes: uint,
  positive-votes: uint,
  quality-score: uint,
  reward-claimed: bool,
  stake-backing: uint
}
```

### Vote Record

```clarity
{
  vote-type: bool,
  stake-weight: uint,
  timestamp: uint
}
```

## Error Codes

| Code | Error | Description |
|------|-------|-------------|
| u100 | `err-owner-only` | Operation restricted to contract owner |
| u101 | `err-not-found` | Requested resource not found |
| u102 | `err-already-exists` | Resource already exists |
| u103 | `err-insufficient-funds` | Insufficient funds for operation |
| u104 | `err-unauthorized` | Unauthorized operation |
| u105 | `err-invalid-amount` | Invalid amount provided |
| u106 | `err-self-interaction` | Self-interaction not allowed |
| u107 | `err-already-voted` | User has already voted |
| u108 | `err-invalid-score` | Invalid score value |
| u109 | `err-stake-required` | Stake required for operation |
| u110 | `err-cooldown-active` | Cooldown period active |
| u111 | `err-invalid-input` | Invalid input parameters |

## Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks development environment
- [Node.js](https://nodejs.org/) v16+ - For running tests
- [Stacks Wallet](https://www.hiro.so/wallet) - For interacting with the contract

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/your-username/proto-trust.git
   cd proto-trust
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Check contract syntax**

   ```bash
   clarinet check
   ```

### Development

#### Running Tests

```bash
# Run all tests
npm test

# Run tests with coverage and cost analysis
npm run test:report

# Watch mode for development
npm run test:watch
```

#### Contract Validation

```bash
# Check contract syntax and analysis
clarinet check

# Format contract code
clarinet fmt

# Generate documentation
clarinet docs
```

### Deployment

#### Testnet Deployment

```bash
clarinet integrate
```

#### Mainnet Deployment

1. Configure your deployment settings in `settings/Mainnet.toml`
2. Deploy using Clarinet or your preferred deployment tool
3. Verify the contract on a block explorer

## Usage Examples

### Basic User Flow

1. **Register as a user**

   ```clarity
   (contract-call? .proto-trust register-user)
   ```

2. **Stake tokens to participate**

   ```clarity
   (contract-call? .proto-trust stake-tokens u1000000) ;; 1 STX
   ```

3. **Create content**

   ```clarity
   (contract-call? .proto-trust create-content 
     "abc123..." ;; content hash
     u"My Great Article" ;; title
     "tech" ;; category
     u500000) ;; stake backing
   ```

4. **Vote on content**

   ```clarity
   (contract-call? .proto-trust vote-content u1 true) ;; upvote content #1
   ```

5. **Claim rewards**

   ```clarity
   (contract-call? .proto-trust claim-content-rewards u1)
   ```

### Advanced Features

#### Building Reputation

- Create high-quality content that receives positive votes
- Participate actively in voting on others' content
- Maintain consistent positive engagement
- Get verified by contract administrators

#### Economic Incentives

- Higher stake amounts increase voting weight
- Quality content earns rewards from the community pool
- Reputation multiplies earning potential
- Following relationships build trust networks

## Security Considerations

### Built-in Protections

- **Sybil Resistance**: Minimum stake requirements and reputation weighting
- **Economic Alignment**: Stake backing ensures skin in the game
- **Anti-Gaming**: Prevention of self-voting and duplicate actions
- **Transparent History**: All actions recorded on-chain

### Best Practices

- Start with small stakes while learning the system
- Build reputation gradually through consistent quality
- Verify the authenticity of content before voting
- Monitor your reputation score and staking levels

## Contributing

We welcome contributions to ProtoTrust! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

### Development Workflow

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Submit a pull request

### Code Standards

- Follow Clarity best practices
- Include comprehensive tests
- Document new functions
- Maintain consistent formatting

## License

This project is licensed under the ISC License - see the [LICENSE](LICENSE) file for details.

## Support

- **Documentation**: [Stacks Documentation](https://docs.stacks.co/)
- **Community**: [Stacks Discord](https://discord.gg/stacks)
- **Issues**: [GitHub Issues](https://github.com/your-username/proto-trust/issues)

## Roadmap

### Phase 1: Core Implementation ✅

- [x] Basic user registration and staking
- [x] Content creation and voting
- [x] Reputation system
- [x] Reward distribution

### Phase 2: Enhanced Features 🚧

- [ ] Advanced content categories
- [ ] Delegation mechanisms
- [ ] Mobile SDK
- [ ] Analytics dashboard

### Phase 3: Ecosystem Growth 🔮

- [ ] Cross-chain integration
- [ ] DAO governance
- [ ] NFT marketplace integration
- [ ] Enterprise solutions
