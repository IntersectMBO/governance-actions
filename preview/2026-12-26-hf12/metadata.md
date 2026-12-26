**Notes (not a part of metadata)**

* Do not alter existing headings: Title, Abstract, Motivation, Rationale, References – these level two headings are reused by downstream scripts

## Title

Hard Fork to Protocol Version 12 (Dijkstra Era Hard Fork)

## Abstract

We propose to upgrade Cardano Mainnet to Protocol Version 12. This upgrade will be achieved via a Hard Fork that will bring us to the Dijkstra ledger era. Following the upgrade:

1. The Cardano mainnet protocol will be upgraded to Major Version 12 and Minor Version 0.  
2. The ledger will transition from the Conway era to the Dijkstra era.  
3. Ouroboros Linear Leios ([CIP-0164](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0164)) will be activated, allowing higher transaction throughput, which can be raised further through later protocol parameter updates.  
4. Nested transactions ([CIP-0118](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0118)), guard scripts ([CIP-0112](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0112)) and ada deposits into account addresses ([CIP-0159, phase 1](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0159#phase-1-ada-support)) will be available.  
5. Plutus V4 will be introduced, giving scripts access to the new transaction and ledger structures.  
6. Staking rewards can be withdrawn without first delegating to a DRep ([CIP-0181](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0181)).  
7. Transaction and block formats will change ([CIP-0167](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0167) and [CIP-0176](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0176)).  
8. New protocol parameters will be introduced for Leios, reference scripts, pledge leverage ([CIP-0050](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0050)) and minimum pool margin ([CIP-0023](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0023)).  
9. The block format and protocol parameters needed for Ouroboros Peras ([CIP-0140](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0140)) will be in place. Peras itself will not be activated; that requires a later hard fork and a separate governance action.

In line with the Cardano Constitution:

1. At least 85% of stake pools by active stake should have upgraded to a version of the node that can support protocol version 12 before ratification of this governance action.  
2. The new updatable protocol parameters must be included in the Constitution's Guardrails Appendix, with suitable guardrails defined. This is addressed by a separate New Constitution governance action.

These conditions will be verified by the Constitutional Committee and SPOs on Preview.

## Motivation

Protocol Version 12 is the first of two planned phases of the Dijkstra era. It brings together a change to the consensus protocol that raises throughput, new transaction and smart contract capabilities, and changes to staking rewards.

Following the hard fork, the protocol will also support new protocol parameters for Linear Leios, reference scripts, pledge leverage ([CIP-0050](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0050)) and minimum pool margin ([CIP-0023](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0023)). These allow throughput and staking incentives to be adjusted later through governance.

The block format and parameters needed for Ouroboros Peras ([CIP-0140](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0140)) are also included, but Peras itself will only be activated in the second phase, by a separate hard fork.

## Rationale

### Technical Evaluation

The submission of this governance action has been recommended by Intersect's Hard Fork Working Group on the 22nd of December 2026.

#### Functionality

This upgrade enables:

1. **Consensus** : Ouroboros Linear Leios ([CIP-0164](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0164)), extending existing Praos consensus protocol to improve transaction throughput and scalability.  
2. **Transaction and scripts**: Nested transactions ([CIP-0118](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0118)), Observe Script type/ Guard scripts ([CIP-0112](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0112)), account address enhancement phase 1 ([CIP-0159](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0159)), Plutus V4 and an updated fee function for reference inputs.  
3. **Staking and governance:** Removal of the DRep requirement for reward withdrawals ([CIP-0181](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0181)), a pledge leverage parameter ([CIP-0050](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0050)) and a minimum pool margin parameter ([CIP-0023](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0023)).  
4. **Parameters**: reference script pricing and limits become protocol parameters rather than hardcoded values.  
5. **Data Formats and serialisation:** removal of `isValid` from standalone transactions ([CIP-0167](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0167)) and non-segregated block body serialisation ([CIP-0176](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0176))

#### Security

Three independent reviews complemented adversarial testing as Leios advanced from early prototypes to release candidates. The reviews guided engineering changes, and the Red Team verified improvements in how the node validates transactions and handles votes.

##### How the Red Team tested Leios

From July to December 2026, the Red Team used the Leios threat model to design tests for successive versions of the Cardano node. The team combined simulations with experiments on controlled development networks and the live Musashi testnet.

To verify changes, the team repeated scenarios that had exposed problems in earlier builds. **Later builds passed targeted adversarial retests for transaction validation and voting.** The December report distinguishes the improvements the team verified from those still awaiting retesting.

##### Anastasia Labs and Bcryptic audits

**Anastasia Labs** reviewed the August prototype’s source code, tracing how the node handles incoming data and makes consensus decisions. Anastasia Labs reported **no Critical findings**. Its Major and Medium findings highlighted where engineers needed to strengthen resource management and validation.

**Bcryptic** compared the Dijkstra ledger implementation with its specifications and examined how the upgrade interacts with Leios. The review identified gaps between the specifications and the code and highlighted the need to verify that the new transaction rules fit within Leios’s timing and capacity limits.

##### OtterSec’s audit

OtterSec reviewed the protocol design alongside the consensus, ledger and networking code. As engineers moved the prototype into the main codebase, the auditors  reported **no Critical findings**.

#### Performance

High-priority testing of Cardano Node 12.0.1 has been completed, including a Linear Leios test run, and the release is considered ready for the Protocol Version 12 hard fork of the Preview testnet.Rollback and reconnection testing will follow. Performance benchmarking of this release is still in progress since Cardano Node 12.0.1 is a pre-release: it is suitable for Preview testnet but is not yet recommended for Mainnet.

#### Sustainability

The upgrade increases the number of transactions the network can process, and so the number that can contribute fees as the reserve diminishes. It also turns several fixed values into protocol parameters, which lets future adjustments be made by governance rather than by a hard fork.

Higher throughput increases the demands on those who run nodes. Machines running block producing nodes should now have 6+ cores, 100Mbps I/O, and a suitably large SSD for UTxOHD.

### Consensus Upgrade

[**CIP-0164 | Ouroboros Linear Leios**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0164)  
The headline feature of the Dijkstra hard fork, Linear Leios lets a block producer announce a larger Endorser Block alongside its Praos block, referencing transactions the base block has no room for. A committee of stake pools votes to certify that block, and its transactions enter the ledger once a later Praos block includes the certificate, so throughput can rise substantially while Praos security guarantees hold. It puts bandwidth and compute that are largely unused on today's nodes to work, and the higher volume matters economically as well, since transaction fees must take over from the diminishing Reserve to sustain rewards and pool profitability.. Endorser Blocks can be certified once enough stake has registered BLS voting keys, and throughput is then raised gradually through protocol parameter updates.

### Staking and Governance Changes

[**CIP-0181 | Remove DRep Requirement for Reward Withdrawals**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0181)  
This CIP removes the requirement that a reward withdrawal be conditioned on governance voting delegation. Under the current Conway governance regime introduced by CIP-1694, rewards continue to accrue normally, but after the bootstrap phase a reward account may be prevented from withdrawing unless its stake credential is delegated for voting to a registered DRep or one of the predefined voting options. This proposal changes the ledger so reward withdrawals are accepted regardless of governance delegation status. The goal is to stop using access to earned staking rewards as a governance-participation lever.

[**CIP-0050 | Pledge Leverage-Based Staking Rewards**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0050)  
Improving decentralization is critical for Cardano’s long-term health and growth. The current reward-sharing scheme (RSS) has yielded a stable but suboptimal level of decentralization. In hindsight, the original parameters k (the desired number of pools) and a₀ (pledge influence factor) have not achieved their intended goals. Many stake pools with zero or minimal pledge manage to attract large delegations, undermining the Sybil-resistance that pledge was meant to provide (Liesenfelt, 2022). This proposal introduces a new pledge leverage parameter, L, into the RSS to more directly and fairly constrain such under-pledged pools. By capping rewards for pools with excessive stake relative to pledge, L penalizes severely under-pledged pools while having minimal effect on well-pledged or small pools.

[**CIP-0023 | Fair Min Fees**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0023)  
This CIP introduces a new protocol parameter, minPoolMargin, which specifies a lower bound on the variable fee (margin) a stake pool may set. The parameter is introduced initially set to 0 to avoid disrupting existing pool certificates. This proposal does not change or reduce the existing minimum fixed pool fee (minPoolCost).

### Transaction and Smart Contract Upgrades

[**CIP-0118 | Nested Transactions**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0118)  
We propose a set of changes that revolve around nested transactions, a construct for composing certain kinds of partially valid transactions, such as unbalanced transactions, or transactions with missing fees. The missing value or data must be provided by a subsequent transaction. Such partially valid transactions, which are called sub-transactions, must be placed into batches by aggregators. The batch must also include a top-level transaction. The completed batch must be fully balanced. Applying a complete batch results in a valid ledger update, however, applying each of the individual transactions would not be possible. This scheme allows users to make and accept swap offers without the need for a centralized exchange or two-way communication. It gives non-ADA holders a way to engage with the Cardano ecosystem. It also creates new business opportunities for users willing to make and accept offers, run aggregator services, subsidize the use of their DApps, etc.

[**CIP-0112 | Guard Scripts (Observe Script Type)**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0112)  
We propose to introduce a new Plutus scripts type Observe in addition to those currently available (spending, certifying, rewarding, minting, DRep). The purpose of this script type is to allow arbitrary validation logic to be decoupled from any ledger action. Since observe validators are decoupled from actions, you can run them in a transaction without needing to perform any associated action (ie you don't need to consume a script input, or mint a token, or withdraw from a staking script just to execute this validator). Additionally, we propose to introduce a new assertion to native scripts that they can use to check that a particular script hash is in required_observers (which in turn enforces that the script must be executed successfully in the transaction). This addresses a number of technical issues discussed in other CIPs and CPS such as the redundant execution of spending scripts, and the inability to effectively use native scripts in conjunction with Plutus scripts.

[**CIP-0159 | Account Address Enhancement (Phase 1)**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0159#phase-1-ada-support)  
Currently, Cardano's account addresses (a.k.a. reward addresses) can only be used for receiving ada from the Cardano protocol (e.g., staking rewards). Under CIP-0159, they will also accept ada deposits from users, provided the account is registered. Transactions can make partial withdrawals and can require the account balance to fall within a stated range. A top-level transaction that uses Plutus V1 to V3 scripts must still withdraw the full balance or nothing.  
This hard fork delivers phase 1 of CIP-0159, which covers ada only. Native assets are left to a later phase.

**Reference scripts pricing and limits**  
Dijkstra makes four existing reference-script limits governable. These limits come from ledger ADR-9 ([https://github.com/IntersectMBO/cardano-ledger/blob/master/docs/adr/2024-08-14_009-refscripts-fee-change.md](https://github.com/IntersectMBO/cardano-ledger/blob/master/docs/adr/2024-08-14_009-refscripts-fee-change.md)), accepted on 2024-08-14 after the reference-script DDoS on mainnet on 25 June 2024. That attack used scripts that cost a node a lot to deserialise but cost the attacker very little. ADR-9 replaced the flat per-byte fee with a tiered curve: the first 25 KiB of a transaction's reference scripts are priced at `minFeeRefScriptCostPerByte`, and the per-byte price rises by a factor of 1.2 for each further 25 KiB. The total is capped at 200 KiB per transaction and 1 MiB per block. Conway hardcoded these four values because there was no time left in that release cycle to add new protocol parameters, and ADR-9 recorded the intent that they "will be turned into proper protocol parameters in the next era." Dijkstra is that era. The four values become protocol parameters: `maxRefScriptSizePerBlock` (key 34, 1,048,576 bytes), `maxRefScriptSizePerTx` (key 35, 204,800 bytes), `refScriptCostStride` (key 36, 25,600 bytes) and `refScriptCostMultiplier` (key 37, 1.2). Dijkstra genesis sets them to the same values Conway hardcoded, so pricing and caps behave exactly as they do today. All four sit in the **NetworkGroup** and **SecurityGroup**, which means SPOs vote on changes to them.

[**CIP-0167 | Remove** `isValid` **from Transactions**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0167)  
We propose removing the `isValid` boolean from the CBOR encoding of standalone transactions (e.g. for mempool). Within blocks, transactions continue to carry an is_valid flag, but as the trailing element of each transaction, set by the block producer (see CIP-0176); it is not part of the serialization used by the transaction author.

[**CIP-0176 | Non-segregated Block Body Serialization**](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0176)  
We propose changing the CBOR encoding of a block body from a segregated layout to a plain sequence of transactions. Current layout: all transaction bodies are concatenated and encoded first, followed by their witness sets, then followed by auxiliary-data hashes, and finally followed by validity flags. Proposed layout: each transaction is serialized in full before the next transaction is written to the stream.

**Plutus V4**  
Plutus V4 introduces a new script context that exposes the new Dijkstra transaction structures: guards, direct deposits and account balance ranges, as well as a script's position within a nested transaction. The Dijkstra hard fork (protocol version 12) introduces five new built-in primitives available across Plutus V1–V4. *MultiIndexArray* enables efficient retrieval of multiple array elements, while *Policies*, *AssetCount*, *KeepPolicies*, and *DropPolicies* provide native operations for inspecting and filtering multi-asset values. These additions extend the functionality available in Conway without introducing any V4-exclusive primitives. Scripts written for Plutus V1, V2 and V3 cannot see these new structures. CIP-0118 describes how such scripts can still be used in a top-level transaction alongside sub-transactions.

### New Protocol Parameters

The hard fork introduces the following protocol parameters. Initial values are taken from the [Dijkstra genesis file](https://github.com/IntersectMBO/cardano-node/blob/3d11801b2dbec354dfcd66943981f553a6b0093b/configuration/cardano/mainnet-dijkstra-genesis.json) in Cardano Node 12.0.1.

**Linear Leios :**

| Parameter | Initial value |
| :---- | :---- |
| `leiosAnnouncementPeriodLength` | 1,000 |
| `leiosVotePeriodLength` | 4,000 |
| `leiosDiffusionPeriodLength` | 7,000 |
| `leiosCommitteeSize` | 600 |
| `leiosQuorumStakeThreshold` | 0.75 |
| `maxEndorserBlockReferencesSize` | 40,000 |
| `maxEndorserBlockTxsSize` | 260,000 |
| `maxEndorserBlockExecutionUnits.memory` | 720,000,000 |
| `maxEndorserBlockExecutionUnits.steps` | 200,000,000,000 |
| `maxRefScriptSizePerEndorserBlock` | 4,000,000 |

**Reference script :**

| Parameter | Initial Value |
| :---- | :---- |
| `maxRefScriptSizePerBlock` | 1,048,576 |
| `maxRefScriptSizePerTx` | 204,800 |
| `refScriptCostStride` | 25,600 |
| `refScriptCostMultiplier` | 1.2 |

**Reference input fees**

| Parameter | Initial value |
| :---- | :---- |
| `refInputsCostPerMultiAssetByte` | 0 |
| `refInputsCostPerDatumByte` | 0 |

**Plutus V4**

| Parameter | Initial value |
| :---- | :---- |
| `plutusV4CostModel` | [Full list in genesis](https://github.com/IntersectMBO/cardano-node/blob/3d11801b2dbec354dfcd66943981f553a6b0093b/configuration/cardano/mainnet-dijkstra-genesis.json#L10) |

**Pledge leverage**

| Parameter | Initial value |
| :---- | :---- |
| `maxPledgeLeverage` | null |

**Minimum Pool margin**

| Parameter | Initial value |
| :---- | :---- |
| `minPoolMargin` | 0 |

**Peras (not used until Peras is activated)**

| Parameter | Initial value |
| :---- | :---- |
| `perasMinCandidateBlockAge` | 90 |
| `perasHealingFactor` | 0.5 |
| `perasCertBoost` | 15 |
| `perasTargetCommitteeSize` | 800 |
| `perasBootstrapRound` | null |
| `perasQuorumThresholdSafetyMargin` | 0.05 |

### Consistency with Guardrails

The relevant guardrails in the Cardano Constitution are:

* **HARDFORK-01:** "The major protocol version must be the same as or one greater than the major version that will be enacted immediately prior to this change. If the major protocol version is one greater, then the minor protocol version must be zero."  
* **HARDFORK-02a:** “Unless the major protocol version is also changed, the minor protocol version must be greater than the minor version that will be enacted immediately prior to this change"  
* **HARDFORK-03:** "At least one of the protocol versions (major or minor or both) must change."  
* **HARDFORK-04a:** "At least 85% of stake pools by active stake should have upgraded to a Cardano Blockchain node version that is capable of processing the rules associated with the new protocol version"  
* **HARDFORK-05:** "Any new updatable protocol parameters that are introduced with a hard fork must be included in this Appendix and suitable guardrails defined for those parameters."  
* **HARDFORK-06:** "Settings for any new protocol parameters that are introduced with a hard fork must be included in the appropriate Genesis file."  
* **HARDFORK-07:** "Any deprecated protocol parameters must be indicated in this Appendix."  
* **HARDFORK-08:** "New Plutus versions must be supported by a version-specific **Plutus cost model** that covers each primitive that is available in the new Plutus version."

This governance action is consistent with all 8 guardrails stated above, provided attention is paid to HARDFORK-04a, as described below.None of these guardrails can be checked by the automated guardrails script.

#### Consistency with HARDFORK-01

The protocol version will be changed from major version 11 (minor version 0) to major version 12 (minor version 0).

#### Consistency with HARDFORK-02a

The major protocol version changes, so the minor protocol version does not need to increase. It will be 0, as HARDFORK-01 requires.

#### Consistency with HARDFORK-03

The major protocol version will change from 11 to 12.

#### Consistency with HARDFORK-04a

The stake pool upgrade status will need to be determined prior to ratification of the governance action. If insufficient stake pools by stake have been upgraded, the action should not be ratified. The minimum node version that supports Protocol Version 12 is [Cardano Node 12.0.1](https://github.com/IntersectMBO/cardano-node/releases/tag/12.0.1). It is the first release that follows the hard fork to Protocol Version 12 without experimental settings.

#### Consistency with HARDFORK-05

New updatable protocol parameters are introduced, as listed above. They and their guardrails were added to the Constitution by a separate New Constitution governance action `gov_action16mtkeyfuaz2esx68gxwpjd8epg5ve4ajy6y564uj77yh7eumg5dqqh3qqup` enacted on Preview testnet on 20-12-2026.
Although Peras parameters are introduced in this hard fork, Peras will not be active until protocol version13. It was decided to postpone Peras parameters addition to the Constitution to allow for Leios + Peras working together, testing and benchmarks.  
Two reference input fee coefficients are set to 0 in the genesis file and are planned to become active at Protocol Version 13, and will be added to the Constitution at that point.

#### Consistency with HARDFORK-06

Initial settings for the new protocol parameters are included in the [Dijkstra genesis file](https://github.com/IntersectMBO/cardano-node/blob/3d11801b2dbec354dfcd66943981f553a6b0093b/configuration/cardano/mainnet-dijkstra-genesis.json) shipped with Cardano Node 12.0.1.

#### Consistency with HARDFORK-07

No existing protocol parameters are deprecated by this hard fork.

#### Consistency with HARDFORK-08

Plutus V4 is a new Plutus version. Its cost model (`plutusV4CostModel`) is included in the [Dijkstra genesis file](https://github.com/IntersectMBO/cardano-node/blob/3d11801b2dbec354dfcd66943981f553a6b0093b/configuration/cardano/mainnet-dijkstra-genesis.json).

### Reversion Plan

The hard fork represents a permanent change to the on-chain ledger rules, including new transaction and block formats. Reversion is only possible in extreme circumstances, using the disaster recovery process that is described in [CIP-0135 | Disaster Recovery Plan for Cardano networks](https://github.com/cardano-foundation/CIPs/blob/master/CIP-0135/README.md).

### In Memoriam

With this hard fork, we remember members of the Cardano community who have recently passed away, and the contributions they made to the ecosystem.

Cardano's success has been shaped by the dedication and contributions of many individuals across the ecosystem.

**Fabian von Bergen**  
Fabian has been a Cardano community member since the ITN, an always critical, respectful, honest and sound voice in Cardano's past who introduced and guided many through the Cardano ecosystem, a well known person on the Cardano Forum and also the SPO of the Tempus Stake Pool and a Cardano Ambassador since the earliest days of the program.  
He was humble and modest, yet hard working person. Kind and smart and always honest and authentic to his perspectives and opinions, a person who said what he thought and stood his ground.

**Professor Steven Lupien**  
Steven had a profound impact on Intersect during a formative period in the organization’s development.  
He drew on decades of executive and governance experience to mentor his fellow Board members, helping them better understand the responsibilities of their positions and the standards of care, judgment, and accountability expected of organizational leaders.  
He also played an important role in structuring Intersect’s business operations so that the organization could serve the Cardano community effectively, sustainably, and with the professionalism required of a global, member-based organization.

**Gregg Morgan**  
Gregg Morgan, known throughout the Cardano community as "Bone", a nickname he had for 30 years, operated BONE pool together with his business partner, a longtime server security specialist.  
Gregg came to Cardano after years immersed in Bitcoin and blockchain study, drawn in by the ideas of researchers like Duncan Coutts and Aggelos Kiayias and by a philosophy he described as rooted in "we the people" and liberty. As a proud member of the Hosky RugPools, he spent his time helping newcomers understand staking, pool selection, and the broader case for decentralization.  
He loved Cardano and he loved racing. It would be hard to say which meant more to him, because he carried the same passion for both.

**Sean Davies**  
Sean Davies was a developer, educator, entrepreneur, and deeply valued member of the Cardano community who believed blockchain should create meaningful opportunities to learn, build, and connect across ecosystems.  
Active in Cardano from 2021, Sean contributed to The Ape Society before founding The Working Dead, a Cardano-native NFT community linking digital ownership with education, token utility, and Learn-to-Earn through the $WORK ecosystem. Through Project Catalyst proposals in Fund 12 and Fund 13, that vision grew into Work.Courses, a cross-chain learning platform built around Cardano wallets, native assets, credentials, and on-chain achievement. Sean also advanced ideas including a Cardano MastersClass, Proof-of-Knowledge, Proof-of-Submission, developer education, and token-gated learning.  
More than his projects, Sean is remembered for his big heart, infectious enthusiasm, and generosity. He freely shared his time, knowledge, and technical skills to help others succeed, strengthening Cardano through both what he built and the people he empowered.

### To the silent heroes

Many people in the Cardano community work around the clock, tirelessly, to achieve great things and more so to help others thrive. They are usually overlooked and not praised as much as others. They did exist and they made a real impact. They do exist and they are making a difference. As we are all about to cross into the new era, it's important to recognize the effort of all community members working together for the greater good.

## References

* [Hard Fork Working Group recommendation - meeting minutes 22-12-2026](https://cardanoupgrades.docs.intersectmbo.org/general/hard-fork-working-group-meeting-minutes/22nd-december-2026)  
* [CIP-0023 | Fair Min Fees](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0023)  
* [CIP-0050 | Pledge Leverage-Based Staking Rewards](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0050)  
* [CIP-0112 | Observe Script Type](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0112)  
* [CIP-0118 | Nested Transactions](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0118)  
* [CIP-0135 | Disaster Recovery Plan](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0135)  
* [CIP-0140 | Ouroboros Peras - Faster Settlement](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0140)  
* [CIP-0159 | Account Address Enhancement](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0159)  
* [CIP-0164 | Ouroboros Linear Leios](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0164)  
* [CIP-0167 | Remove isValid from transactions](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0167)  
* [CIP-0176 | Non-segregated Block Body Serialization](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0176)  
* [CIP-0181 | Remove DRep Requirement for Reward Withdrawals](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0181)  
* [Dijkstra Hard Fork Planning](https://product.cardano.intersectmbo.org/hardfork-planning/dijkstra/)  
* [Dijkstra Upgrade Overview](https://cardanoupgrades.docs.intersectmbo.org/dijkstra-era/dijkstra-overview)  
* [Dijkstra Era Scope](https://github.com/IntersectMBO/cardano-node/issues/6634)  

## Authors

* 