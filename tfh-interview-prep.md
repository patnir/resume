# Tools for Humanity / World Chain -- Interview Prep

## Role: Head of World Chain

Based in San Francisco, in-office. $306K-$360K + long-term incentives.

---

## 1. What They Want You To Do

**Own World Chain end-to-end:**
- Define the chain architecture roadmap in collaboration with product stakeholders
- Enable on-chain privacy, alternate auth methods for transactions, priority block space
- Potentially re-architect core infrastructure or overhaul blockchain design entirely

**Decentralization:**
- Design a credible decentralization strategy for the chain
- Distribute AMPC and critical services across independent operators with SLAs, telemetry, third-party reviews
- Align fees and incentives (including World ID Fees) so neutral parties can run infra sustainably

**Interoperability and DevX:**
- Ship SDKs for uniqueness and credential attestations
- Developers integrate once, run across EVM, mobile, and at least one non-EVM stack
- Stable, deterministic APIs -- reads and writes behave the same under load
- Reference apps and tests so first integrations land same-day

**Team Building:**
- Build a senior, co-located SF team: protocol, ZK, security, infra
- Hire 8-12 exceptional ICs with clear bars
- Hands-on leadership: specs, code reviews, on-call, capacity reviews, chaos drills, postmortems
- Publish research and standards work

**Must-have:** Hands-on technical skills, ability to manage high-performing teams and hire senior engineers, excellent communication and leadership presence.

**Nice-to-have:** L1/L2 protocol architecture, ZK literacy, Ethereum/rollup stack, audited upgradeable on-chain systems with SLOs, EIP/standards authorship, multi-client experience, open protocol community leadership, device attestation/secure hardware.

---

## 2. Key Things You Need to Know / Study

### 2.1 World Chain Architecture
- World Chain is an **OP Stack L2** (Optimism rollup on Ethereum), secured by Ethereum
- Powered by **Reth** (Paradigm's Rust Ethereum execution client)
- Uses **rollup-boost** -- a block building sidecar for external block production via Engine API
- Implements **Priority Blockspace for Humans (PBH)** via the World Chain Builder -- verified humans get priority transactions
- Block time: 2 seconds, block gas limit: 30M, EVM equivalent
- Part of the **Superchain** ecosystem
- AMPC (Advanced Multi-Party Computation) used for privacy-preserving operations

**Important context: Base is moving OFF OP Stack.**
- Base announced migration to a new unified, Base-operated stack (base/base repo) in 2026
- Reasons: faster shipping cadence (3 to 6 hard forks/year), reduced complexity, Ethereum alignment
- Base Azul (May 13, 2026): first independent upgrade -- multiproofs (TEE + ZK), new clients, ~99% fewer empty blocks, 5,000 TPS bursts
- This means World Chain and Base are diverging architecturally -- World Chain stays OP Stack, Base is going independent. You have perspective on BOTH

### 2.2 World ID System
- Iris-based biometric verification via the Orb hardware device
- Iris code: 12,800-digit binary number representing unique iris patterns
- 1:N uniqueness verification (not 1:1 like FaceID -- fundamentally different problem)
- Uses SMPC (Secure Multi-Party Computation) to check uniqueness without revealing biometric data
- Zero-knowledge proofs for anonymous verification -- user proves "I am human" without revealing identity
- Unlinkable nullifiers preserve anonymity across services
- 17M+ verified humans, 38M+ total users across 160 countries
- Credential delegation to AI agents is a designed feature (agent-on-behalf-of-human)

### 2.3 Proof of Human (PoH) -- Core Thesis
- AI agents are becoming indistinguishable from humans online
- Content authenticity alone is insufficient; participation authenticity is what matters
- PoH must be: inclusive/scalable, unique (exactly 1 per person), person-bound, privacy-preserving
- Government IDs don't work: no uniqueness guarantee, surveillance risk, excludes billions
- FaceID doesn't work: only 1:1 matching, can't do 1:N at global scale, phone sensors can be spoofed
- CAPTCHAs are already solved by AI
- Without PoH: mass disinformation, election manipulation, scalable fraud, privacy-invasive tracking

### 2.4 Privacy Architecture
- Iris images are converted to iris codes, then into derivative codes
- Original biometric data is deleted from the Orb after processing
- Derivative codes are encrypted, keys deleted, distributed across separate secure servers
- Zero-knowledge proofs allow proving humanity without revealing identity
- Controversy: derivative codes cannot be fully deleted (needed for uniqueness), EU regulators challenged this

### 2.5 Orb Hardware & Verification Pipeline

**Hardware:**
- Custom biometric imaging device, open-sourced (Oct 2025)
- Two-camera system: wide-angle (scene capture) + telephoto with 2D gimbal mirror (iris capture)
- Multispectral imaging: 740nm, 850nm, 940nm infrared LEDs for iris capture and fraud detection
- Additional sensors: thermal camera, 3D time-of-flight (ToF), infrared wide-angle
- Compute: NVIDIA Jetson Xavier NX (next-gen uses Jetson with 5x AI perf), runs neural networks locally
- Custom telephoto lens optimized for near-infrared, liquid lens for millisecond autofocus
- GPS module for location-based fraud prevention, Wi-Fi 6 + optional LTE
- Tamper detection security subsystem (details intentionally not published)
- Custom 100Wh exchangeable battery (same 18650 cells as Tesla Model S)

**Iris Recognition Pipeline (IRIS) -- 4 steps:**
1. **Segmentation**: Neural network classifies every pixel (pupil, iris, sclera, eyelash) to determine eye geometry and validate image quality
2. **Normalization**: Converts iris texture from Cartesian to polar coordinates for standardized representation
3. **Feature Extraction**: 2D Gabor wavelet filters generate an iris code -- each grid point produces 2 bits from filter response, creating a 12,800-bit unique representation
4. **Iris Code Matching**: Hamming distance between iris codes checks uniqueness against all previously registered codes

**Anti-fraud pipeline (all runs locally on-device):**
- Neural network liveness check (infrared + thermal + ToF confirms real human, not a photo/screen)
- Multispectral analysis detects prosthetic/printed irises
- All fraud detection runs on the Jetson -- no images leave the device unless user explicitly opts in

**Privacy flow after verification:**
- Iris image converted to iris code on-device
- Original images deleted from Orb
- Iris code converted to multiple derivative codes (none individually linkable to original)
- Decryption keys deleted
- Derivative codes distributed across separate secure servers
- ZK proofs allow proving "I am human" without revealing which human

**Open source:**
- Orb hardware files: github.com/worldcoin/orb-hardware
- Orb core software: github.com/worldcoin/orb-core (Rust)
- IRIS pipeline: open-sourced Dec 2023 under MIT license
- Trained on University of Notre Dame dataset, not user data

### 2.6 Technical Stack to Brush Up On
- **OP Stack / Optimism rollups** -- World Chain is built on this
- **Zero-knowledge proofs (ZKPs)** -- core to privacy-preserving verification
- **Secure Multi-Party Computation (SMPC/AMPC)** -- used for uniqueness checks
- **EIPs / Ethereum standards process** -- they want someone who can author standards
- **Sequencer decentralization** -- key challenge for L2s, directly relevant to their decentralization roadmap
- **Cross-chain interoperability** -- SDKs that work across EVM and non-EVM
- **Device attestation** -- Orb hardware integrity verification

### 2.6 Your Direct Overlap (talk about these)
- **Base is also an OP Stack L2** -- you literally work on a sibling chain in the Superchain
- **Base Verify = identity verification** -- directly parallel to World ID (anti-Sybil, human verification)
- **TEEs at Coinbase** -- trusted execution environments for privacy, maps to their AMPC/privacy needs
- **Ironfish = private UTXO chain** -- you built privacy-preserving blockchain infrastructure
- **FROST multi-sig** -- cryptographic protocol implementation, shows ZK-adjacent skills
- **Bridge integration at Ironfish** -- cross-chain interoperability experience
- **Developer adoption / SDK work** -- they want someone who builds great DevX
- **API design** -- they want stable, deterministic APIs
- **Hiring and team building** -- they want you to build a team of 8-12

---

## 3. Questions They'll Likely Ask You

- How would you approach decentralizing the sequencer for an OP Stack L2?
- How do you think about priority blockspace for verified humans vs. open access?
- What's your experience with ZK proof systems? How would you evaluate different proving systems?
- How would you design SDKs that work across EVM and non-EVM chains?
- Tell me about a time you re-architected core infrastructure at scale.
- How do you hire and build a senior protocol engineering team?
- How do you think about the tradeoff between privacy and compliance?
- What's your take on the L2 landscape and World Chain's positioning?

---

## 4. Questions You Should Ask Them

- What's the current sequencer architecture and what's the timeline for decentralization?
- How much of the chain is custom vs. vanilla OP Stack today?
- What's the relationship between World Chain and Optimism governance?
- How do you think about World Chain vs. other identity-focused chains?
- What does the current on-chain privacy roadmap look like? Are you evaluating specific ZK frameworks?
- What's the current team composition and where are the biggest gaps?
- How much autonomy does the Head of World Chain have in defining the roadmap vs. product-driven requirements?

---

## 5. Article Summaries

### TIME Magazine: "The Orb Will See You Now" (May 2025)
Deep-dive cover story on Tools for Humanity. Key points:
- Sam Altman co-founded TFH in 2019 anticipating that AI would make human/bot distinction impossible online
- Alex Blania (CEO) runs day-to-day operations, met Altman while at Caltech
- The Orb scans your iris, generates a 12,800-digit iris code, issues a World ID and Worldcoin (~$42 worth)
- 12M verified at time of article, behind schedule on 50M goal by end of 2025
- US rollout: 7,500 Orbs arriving in dozens of American cities over 12 months
- Privacy controversy: derivative iris codes can never be fully deleted (needed for uniqueness). EU regulators in Germany ordered full deletion, TFH appealed
- Total Worldcoin market cap ~$12B. 75% reserved for human sign-ups, 25% for investors/staff
- TFH raised $244M from investors including Coinbase and a16z
- Building toward AI agent delegation: users can delegate World ID to agents acting on their behalf
- Altman attended Mar-a-Lago dinner with Trump; credits relaxed crypto regulations for US launch

### World in 2025 (Year-in-Review Blog Post)
- 38M users, someone signed up every 1.7 seconds, verified every 3.6 seconds
- World App became the most-used self-custody wallet globally (by MAU) in September 2025
- Mini Apps saw 2B opens in just over a year
- Expanded to UK, Taiwan, and US
- SF flagship in Union Square, Governor Newsom attended
- Next-gen Orb: NVIDIA Jetson processors, 5x AI performance, manufactured in Richardson, TX
- Orb hardware open-sourced in October
- New World App: end-to-end encrypted messaging (World Chat), virtual bank accounts in 18 countries (receive paychecks in USDC), 500+ Mini Apps
- Partnerships: Match Group (Tinder), Razer, Mythical Games

### TechCrunch: Tinder, Visa Partnerships (April 2025)
- Match Group partnership: verify Tinder users in Japan using World ID
- Kalshi and Morpho: sign in with World ID
- Visa: launching "The World Card" -- spend crypto anywhere Visa is accepted, auto-exchange crypto to fiat
- Surprise announcement: collaboration with Stripe for payments on Stripe-enabled sites
- World has raised hundreds of millions in VC but hasn't breached mainstream yet

### Razer Partnership (March 2025)
- "Razer ID verified by World ID" -- proof of human for gamers
- 71% of gamers say bots ruin multiplayer competition
- 87% say it's important to know if they're competing against a human
- 18% have stopped playing a game entirely due to bots
- First game integration: TOKYO BEAST (Q2 2025)

### Forbes: OpenAI Biometric Social Network (Jan 2026)
- OpenAI exploring biometric verification tied to social networking
- Signals convergence between OpenAI and TFH missions
- Validates the proof-of-human thesis from multiple directions

### Private Proof of Human (Engineering Blog, March 2026)
This is the technical thesis document. Core arguments:
- AI agents are becoming indistinguishable from humans; content authenticity alone is insufficient
- PoH must provide absolute uniqueness (exactly 1 credential per human) -- even allowing 10 per person breaks the system (1% selling 9 of 10 = 31M fake US identities)
- FaceID fails: only does 1:1 matching, not 1:N. Phone sensors can be spoofed with MIPI stream injection
- Government IDs fail: no uniqueness guarantee, excludes billions, surveillance risk, governments can print fakes
- CAPTCHAs fail: AI solves them
- Iris biometrics + purpose-built hardware (the Orb) is the only known combination meeting all constraints
- Privacy is achieved through: SMPC for uniqueness checks, ZK proofs for anonymous verification, unlinkable nullifiers, distributed encrypted storage
- Key use cases: limit scalable deception, impersonation resistance, protect public discourse, agent-on-behalf-of-human, enable freedom of speech, infrastructure for potential UBI/benefits distribution

### Whitepaper: Building World
- World Network = Proof of Human + new economic infrastructure + real human network
- Goal: maximize individual empowerment
- Three pillars: the Orb (hardware), World ID (identity), World App (interface) + World Chain (blockchain)
- World Chain provides the settlement and coordination layer
- WLD token powers governance, identity, and financial access

---

## 6. Key Numbers to Know

| Metric | Value |
|--------|-------|
| Total users | 38M+ |
| Orb-verified humans | 17M+ |
| Countries | 160+ |
| Sign-up rate | 1 every 1.7 seconds |
| Verification rate | 1 every 3.6 seconds |
| Mini App opens | 2B+ |
| Mini Apps live | 500+ |
| WLD market cap | ~$12B |
| Total VC raised | $244M+ |
| Employee count | 400+ |
| Orbs planned for US | 7,500 |
| Iris code length | 12,800-digit binary |

---

## 7. Your Narrative

You are one of the most natural fits for this role:

1. **You work on Base, a sibling OP Stack L2.** You understand the Superchain, the sequencer, the rollup architecture. World Chain is built on the same stack.

2. **You built identity verification infrastructure.** Base Verify is directly parallel to World ID -- anti-Sybil, human verification, scaling to 250K verifications. You understand the problem space intimately.

3. **You built privacy-preserving blockchain infrastructure.** Ironfish was a private UTXO chain. You implemented FROST threshold signatures (cryptographic protocol work adjacent to ZKPs). You work with TEEs at Coinbase for privacy.

4. **You are a developer experience expert.** You designed public APIs, built integration ecosystems, authored documentation, shipped SDKs. They want someone who makes DevX excellent.

5. **You build and scale teams.** 200+ interviews at Ridgeline, managed 9 engineers across 3 products, hired at Fire. They want you to build a team of 8-12.

6. **You are a founder who has navigated acquisitions.** You understand what to build at each stage -- from scrappy prototype to production infrastructure at a public company. TFH is at the inflection point between startup and infrastructure company.
