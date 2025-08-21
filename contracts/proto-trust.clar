;; ProtoTrust - Bitcoin-Secured Social Staking & Reputation Engine
;;
;; Summary:
;; ProtoTrust is a decentralized reputation and content monetization protocol
;; that transforms social interactions into measurable economic value.
;;
;; Description:
;; By combining staking mechanics, on-chain reputation, and incentive-aligned
;; content validation, ProtoTrust creates a trust economy for creators,
;; curators, and communities. Built on Stacks and secured by Bitcoin, the
;; protocol enables users to stake to participate, publish content with
;; economic backing, vote with weighted influence, and earn BTC-denominated
;; rewards based on community consensus. Reputation grows or decays with
;; transparent interactions, ensuring Sybil resistance and a merit-based
;; social layer for Web3 applications.
;;
;; Key Features:
;; - Stake-to-Participate: Users must stake tokens to publish or vote,
;;   aligning incentives with accountability.
;; - Trust as Currency: Reputation scores evolve dynamically through
;;   actions, interactions, and peer validation.
;; - Reward Distribution: BTC-backed pools distribute rewards to creators
;;   and validators based on quality signals.
;; - Social Graph: Following, voting, and reputation histories form a
;;   transparent trust network.
;; - Admin Controls: Configurable parameters, emergency safeguards, and
;;   user verification ensure adaptable governance.
;;

;; Error Codes & Ownership
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-insufficient-funds (err u103))
(define-constant err-unauthorized (err u104))
(define-constant err-invalid-amount (err u105))
(define-constant err-self-interaction (err u106))
(define-constant err-already-voted (err u107))
(define-constant err-invalid-score (err u108))
(define-constant err-stake-required (err u109))
(define-constant err-cooldown-active (err u110))
(define-constant err-invalid-input (err u111))

;; Global State
(define-data-var contract-enabled bool true)
(define-data-var min-stake-amount uint u1000000) ;; Minimum stake: 1 STX
(define-data-var reputation-multiplier uint u100)
(define-data-var content-reward-pool uint u0)
(define-data-var platform-fee-rate uint u50) ;; 0.5% platform fee

;; Core Data Structures

;; User Registry
(define-map users
  principal
  {
    reputation-score: uint,
    total-content: uint,
    total-earnings: uint,
    stake-amount: uint,
    last-action-block: uint,
    verified: bool,
    join-block: uint,
  }
)

;; Content Registry
(define-map content
  uint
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
    stake-backing: uint,
  }
)

;; Votes per content
(define-map votes
  {
    content-id: uint,
    voter: principal,
  }
  {
    vote-type: bool, ;; true = upvote, false = downvote
    stake-weight: uint,
    timestamp: uint,
  }
)