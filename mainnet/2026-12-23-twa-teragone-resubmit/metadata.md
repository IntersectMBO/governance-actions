## Title

REVISED PROPOSAL: Withdraw ₳1,917,224 for Mithril maintenance for Q1 2027.

## Abstract

The purpose of this proposal is to replace the previous proposal (Governance Action ID: `gov_action1pkdqx3znue3fhmys936p23ftm4j5yhglkvcedk76r5nt9zl6092sqvsveqr`, amount: ₳2,317,500).
After revised feedback from DReps, Teragone Factory requests ₳1,917,224 from the Cardano Treasury to fund one quarter, Q1 2027, of continued Mithril protocol maintenance, administered by Intersect.
In the unlikely case that both proposals are enacted, we will return the full amount of the proposal enacted second to the Treasury.

The quarter covers three milestones:

* Ledger state certification (MVP): a new certificate type so any client can download and verify the Cardano ledger state.  
* Debt reduction and maintenance: critical and high-severity bugs resolved, new Cardano node versions supported.  
* Hosting of production and testing aggregators, SNARK provers, artifacts and Leios readiness.

For the removed milestones from the previous proposal they will be reviewed and validated within the longer-term roadmap being prepared with IOG.

## Motivation

Mithril’s current Treasury funding ends on 31 December 2026. The longer-term funding plan for the protocol is designed to start in April 2027. That leaves January to March 2027 with nothing funded.

While Mithril’s importance as foundational Cardano infrastructure is widely recognised, a recurring expectation was to prioritise operational continuity, reduce the scope of Q1 and consider further developments as part of a longer-term roadmap. We have taken this feedback into account and made concrete changes:

* Reduced scope: from six to three milestones, prioritising maintenance, infrastructure and just one new development: Ledger State Certification.  
* Reduced team size: aligned with the revised delivery scope.  
* Updated ADA/USD reference rate: from $0.20 to $0.13, reflecting current market conditions.  
* Reduced funding request: from ₳2,317,500 to ₳1,917,224, representing a 17.3% reduction in ADA and a 45% reduction in USD reference budget, from $463,500 to $249,239.

## Rationale

This is a deliberately narrow, single-quarter request. It doesn’t commit the Treasury beyond Q1 2027 and leaves the longer-term plan to be judged on its own merits.

### Alignment with Cardano Pillars

| Pillar | Alignment | How Mithril Contributes |
| :---- | :---- | :---- |
| Pillar 1: Infrastructure & Research Excellence | Fully aligned | State proofs strengthen cross-chain interoperability. |
| Pillar 2: Adoption & Utility | Fully aligned | Faster sync times lower onboarding friction and unlock new tooling for exchanges, wallets, and monitoring. |
| Pillar 4: Community & Ecosystem Growth | Fully aligned | Mithril enables community-built tools (bridges, light wallets, full wallets, light clients, monitoring tools) to emerge around Cardano. |

### Milestones/Budget breakdown

| Milestones | Deliverable | Duration | Cost |
| ----- | ----- | :---: | :---: |
| Cardano Node Ledger state certification - MVP | A new certification type for  the deterministic ledger snapshot implemented in the Cardano node. | Q1 2027 12 weeks | ₳775,716 |
| Debt reduction and Maintenance | Continuous improvement of the codebase, bug fixes and creation of new distributions. | Q1 2027  6 weeks | ₳457,387 |
| Infrastructure for production and testing of Mithril | Hosting of the Mithril aggregators for the testing and production networks, the SNARK provers, and serving of the artifacts used for fast bootstrap of the Cardano node. Leios warmup. Please see: [https://hackmd.io/@hmtJxv1LSXqtJkgFZZrdRA/rySQ_veRMg](https://hackmd.io/@hmtJxv1LSXqtJkgFZZrdRA/rySQ_veRMg) | During Q1 2027 | ₳628,280 |
| | | | |
| Delivery subtotal | | | ₳1,861,383 |
| Intersect delivery fee | | | ₳55,841 |
| **Total** | | | **₳1,917,224** |

Any unused funds, and a fair share of any surplus from a rise in the ADA price, will be returned to the Treasury.

### Net Change Limit Compliance

The requested amount does not at time of submission, on its own or in aggregate, breach the applicable [500M Net Change Limit](https://cardanoscan.io/govAction/gov_action15atytcy8ru7mkcs8m7r8mx7k5x36t0h6grtgmak6v5wmf4nq07lsqhakceq) covering Epoch 613 to Epoch 713.

In accordance with the guardrail TREASURY-02a, this withdrawal does not exceed the NCL at the moment of submission.

### Audit & Oversight

Audit and oversight costs are included within the overhead applied to this proposal. The Intersect administration fee covers administrative oversight and is reflected within the cost of this proposal.Independent oversight will be provided through Intersect and technically capable third-party, including reporting obligations and milestone-based disbursement controls. We have an engagement with the third party auditor Dquadrant, who independently reviews our key deliverables before each milestone is accepted.

### Prior Treasury Funding Disclosure

In accordance with Article II, Section 7(2), Teragone Factory discloses that it has received ada from the Cardano Treasury within the prior 24 months.

| Proposal ID | Total Budget | Currency | Duration |
| :---- | :---- | :---- | :---- |
| [gov_action1k02990lhw6wh74t7c6ufw3mqaek9ujtvyan99dj5qv5kvcs7pn8s24l0u4y](https://explorer.cardano.org/governance-action?id=b3d452bff7769d7f557ec6b8974760ee6c5e496c276652b654032966621e0ccf05) | ₳3,810,423 | ada | 6 months |

### Intersect Budget Management Tooling

To administrate treasury funds on-chain, Intersect will utilize the treasury management smart contract framework developed by Sundae Labs. A new instance of these smart contracts has been deployed for 2026, mirroring the contracts from the 2025 budget cycle.

* The 2026 Treasury Reserve Smart Contract stake address: stake1784sdxt6jjennmstphgdu7l7c2scf5d02a6cve2dgn5s2kq5u3j9v  
* The 2026 Treasury Reserve Smart Contract payment address: addr1x84sdxt6jjennmstphgdu7l7c2scf5d02a6cve2dgn5s2k8tq6vh499n88hqkrwsmealas4psng674m4sej5638fq4vqmxs59w  
* The 2026 Project Specific Smart Contract payment address: addr1x9d6k9z6t6fvsetj2djmerargk475lef9gfvshy4rwh4h7jm4v295h5jepjhy5m9hj86x3dtafljj2sjepwf2xa0t0aq048cay

#### Specifics

Intersect will utilize a single Treasury Reserve Smart Contract (TRSC), with one Project-Specific Smart Contracts (PSSC). Intersect’s management consists of five ‘admin’ and three Intersect ‘leadership’ roles. An Oversight Committee consisting of six external, independent third-party entities will provide checks and balances on Intersect, and safeguard against errors and unilateral control. The administration of both TRSC and PSSC will be managed by Intersect, with external oversight on certain actions from the Oversight Committee.  
The Oversight Committee consists of Sundae Labs, Cardano Foundation, Dquadrant, NMKR, Sundial and Eternl. Their role is to independently verify key administrative actions using on-chain logic, ensuring accuracy and consistency without exercising discretion over governance decisions.  
For all details on Intersect’s configuration please see the [Smart Contract Guide](https://admin-services.docs.intersectmbo.org/governance/smart-contracts) on the knowledgebase.  
The high level permissions are as follows:

* TRSC Fund and PSSC Modify  
  * Two of the five Intersect admins, two of the six trusted entities and one of the three Intersect leadership sign-off must authorize  
* TRSC Disburse  
  * Two of five Intersect admins, three of six trusted entities and two of three Intersect leadership sign-off must authorize  
* TRSC Pause and Resume  
  * Two of five Intersect admins, and one of three Intersect leadership sign-off must authorize  
* TRSC Sweep  
  * One of five Intersect admins, and one of three Intersect leadership sign-off must authorize  
* TRSC Reorganize  
  * Two of five Intersect admins and three of six trusted entities must authorize

#### Processes

Upon enactment of this governance action, funding for this project will be directed into the TRSC’s stake address. All instances of TRSC and PSSC can not be staked with a SPO and are delegated to the auto-abstain predefined DRep. From here funds will be withdrawn into a UTxO remaining at the TRSC payment address.  
When the Legal contract is prepared and the vendor is ready, funding for this project will be transferred using the Fund action to the PSSC. All milestones will be outlined within the metadata.  
A dashboard is available ([treasury.sundae.fi](https://treasury.sundae.fi/budgets/51486a2f1496d4d3a688a9b111971aa9b731ed045d900b601345ca4e)) for the community to audit the TRSC or PSSC and track metrics related to this withdrawn ada as well as being immutably verifiable on chain.

## References

* [Mithril Protocol - Q1 2027 Maintenance Full Proposal (.doxc)](https://docs.google.com/document/d/1a16JFeKerJAPCpZiBIcSJAU-8HwTivqbGQc-ts7b8ok/edit?tab=t.0#heading=h.w5ig2ij9xxn1)  
* [Mithril Protocol - Q1 2027 Maintenance Full Proposal (IPFS)](ipfs://bafkreib27ctunc6tju2srt4m7bcjminsb5gce6ebtw7vxfhsjil565bffe)  
* [Automating Accountability: Cardano's Smart Contract Framework Blog](ipfs://bafybeihqx4ae72z7suqfnxrpqpqithp43cai7o2uuewnqtezgaoyc3ptyq)  
* [Sundae Labs Budget Management Smart Contracts Github Repository](https://github.com/SundaeSwap-finance/treasury-contracts)  
* [Budget Management Smart Contracts TxPipe Audit Report](ipfs://bafybeiccnwejbgj43wo6hrlseckkkmprtoqc5cfuy2hesm6c6yealwho3e)  
* [Budget Management Smart Contracts MLabs Audit Report](ipfs://bafybeiah5fnjhda5hemj3qvaehc4mre3qllqzw2l7mkdsguytn4ftgafw4)  
* 

## Authors
