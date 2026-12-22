# Markdown Representation of metadata.jsonld

## Title

Update the Constitution and Guardrails Script for Dijkstra Era Parameters

## Abstract

Intersect, on behalf of its Technical Steering Committee, proposes to amend the Cardano Constitution and to replace the Guardrails Script, so that the protocol parameters that the Dijkstra hard fork (Protocol Version 12) introduces for Ouroboros Linear Leios, reference scripts and pool economics are named in Appendix I with guardrails and can be changed through on-chain governance.

**What changes.** Appendix I and one item in Article III. The amendment:

1. adds 15 new updatable protocol parameters, each with guardrails: nine for Ouroboros Linear Leios (CIP-0164), four for reference-script limits and pricing, `minPoolMargin` (CIP-0023) and `maxPledgeLeverage` (CIP-0050);
2. amends four definitions and a small set of existing guardrails. Three existing parameters become more tightly constrained: `minFeeRefScriptCostPerByte` gains a floor of 15 lovelace per byte, `poolRetireMaxEpoch` can no longer be set to 0, and `minPoolCost` can go below 170 ada only with a positive `minPoolMargin`;
3. adds item 5 to Article III, Section 1. In deciding whether a governance action is constitutional, the Constitutional Committee may consult, or commission analysis from, any party it considers relevant, and must publish that it did so. This applies to every governance action;
4. replaces the Guardrails Script hash, for the first time, so that the script-checkable guardrails are enforced on-chain.

**What does not change.** No protocol parameter value and no voting threshold. This governance action does not initiate the hard fork, and it does not set a minimum pool margin, a pledge leverage cap or Leios capacity.

**Who votes.** The Constitutional Committee and DReps. Stake Pool Operators (SPOs) do not vote on New Constitution governance actions. SPOs vote on later changes to the 13 new Leios and reference-script parameters, but not on changes to `minPoolMargin` or `maxPledgeLeverage`.

**If not ratified.** The current Constitution and Guardrails Script stay in force. The hard fork can still proceed, but the new parameters stay fixed at their Dijkstra genesis values until a later amendment names them.

The text is version 11 of Constitutional Amendment Proposal 12 (CAP-12, "Dijkstra era parameters"), developed in public on the Constitutional Amendment Portal from 2026-10-01 and marked ready on 2026-12-16. The Hard Fork Working Group recommended submission on 2026-12-15. The Technical Steering Committee ratified version 11 on 2026-12-16 with two conditions, both since met.

## Motivation

This governance action amends Appendix I of the Cardano Constitution, adds one item to Article III, Section 1 and replaces the Guardrails Script, so that protocol parameters introduced by the Dijkstra hard fork can be governed on-chain.

The Dijkstra hard fork (Protocol Version 12) introduces a new ledger era and, with it, new updatable protocol parameters. This amendment covers 15 of them. Under the current Constitution none of them can be changed. Three guardrails in Appendix I, identified by their labels, apply:

- **PARAM-01** states that any protocol parameter that is not explicitly named in Appendix I must not be changed by a Parameter Update governance action. The Guardrails Script enforces this on-chain.
- **HARDFORK-05** requires that any new updatable protocol parameters introduced with a hard fork are included in Appendix I, with suitable guardrails defined for them.
- **NEW-CONSTITUTION-01a** requires a New Constitution governance action to be submitted to define those guardrails.

The hard fork itself can proceed without this amendment. Until the Constitution names the new parameters, however, each of them stays fixed at the value it is given in the Dijkstra genesis file, and the Cardano Community has no means to adjust it.

### Consequences of Leaving the Constitution Unchanged

- **Ouroboros Linear Leios (CIP-0164), the protocol change that raises transaction throughput.** The plan is to enter the Dijkstra era with conservative Leios settings and to raise capacity in measured steps, each supported by evidence from mainnet and from benchmarking. Every such step is a Parameter Update governance action. Without this amendment none of them can be submitted, and Leios capacity, timing and committee settings cannot respond to measured network behaviour or to demand.
- **Reference-script protection.** The size limits, pricing stride and cost multiplier that protect the network against the reference-script denial-of-service attack of June 2024 are fixed constants in the Conway ledger. Dijkstra makes them protocol parameters so that they can be tuned if attack patterns or costs change. They cannot be changed until the Constitution lists them.
- **Maximum pledge leverage (CIP-0050).** `maxPledgeLeverage` is introduced unset, which leaves the rewards calculation exactly as it is today. The feature has no effect until a Parameter Update governance action sets a first value, which is only possible once the parameter is listed.
- **Minimum pool margin (CIP-0023).** `minPoolMargin` is introduced at 0, so it has no effect until a Parameter Update governance action sets a first positive value, which is only possible once the parameter is listed.

### Why Guardrails Are Needed Now

Listing a parameter without limits would be unsafe. If a parameter is listed in Appendix I with no script-checkable guardrails, PARAM-02a requires the Guardrails Script to accept any value proposed for it. Most of the new parameters affect throughput, denial-of-service resistance or the security of block certification. The amendment therefore defines, for every new parameter, what it controls, which parameter group and critical-parameter list it belongs to, and the limits within which governance may set it.

### Why Article III Changes

One change is not about the new parameters. Many of the new guardrails cannot be checked by the Guardrails Script and depend on evidence, such as benchmarks and security analysis, which the Constitutional Committee (CC) must assess. During consultation, the Chair of Intersect's Technical Steering Committee asked for an independent security assessment to be required for changes that weaken protection. The author of CAP-12 did not adopt that requirement, because it would make a governance action depend on a party the Constitution does not identify, and proposed a general provision in its place: a new item 5 in Article III, Section 1, under which the CC may consult, or commission analysis from, any party it considers relevant, and must publish that it did so. The item applies to every governance action. It was added in version 10 of CAP-12, published on 2026-12-15.

### Dependency and Timing

There is no technical dependency between this governance action and the Hard Fork Initiation governance action for Protocol Version 12. Enacting this amendment before the hard fork changes no parameter value.

There is a constitutional reason to enact it first: HARDFORK-05 requires parameters introduced with a hard fork to be named in Appendix I, and the CC assesses the Hard Fork Initiation governance action against that guardrail (see "Consistency with Guardrails"). Intersect's Hard Fork Working Group recorded on 2026-11-17 a preference for submitting it before the hard fork, so that the new parameters are governable from the first epoch of the new era. No mainnet hard fork date has been set.

If this governance action expires without ratification, the deposit is returned and the amendment can be submitted again.

## Rationale

### Summary of the Vote

Safeguards: enacting this governance action changes no parameter value. Every later change to a new parameter is a separate Parameter Update governance action with its own vote, and the Guardrails Script rejects any value outside the ranges below. Stake Pool Operators vote on changes to 13 of the 15 new parameters. The amendment can be reversed by a further New Constitution governance action (see "Reversion Plan").

- **Action type.** New Constitution governance action, submitted by Intersect.
- **On-chain change.** Two items are replaced: the Constitution anchor (URL and hash of the Constitution text) and the Guardrails Script hash (current: `fa24fb305126805cf2164c161d852a0e7330cf988f1fe558cf7d4a64`; proposed: `e623a8691d4dbff81fac6c1c231d0482f1f20a9e6afe4d021b104977`).
- **If ratified.** The Constitution text changes in Appendix I and in Article III, Section 1, where one item is added. The 15 new protocol parameters become changeable by later Parameter Update governance actions, within the guardrails and outer ranges described below. Four definitions are amended. Three existing parameters (`minFeeRefScriptCostPerByte`, `poolRetireMaxEpoch`, `minPoolCost`) become more tightly constrained. The Constitutional Committee (CC) is expressly permitted to consult, or commission analysis from, any party it considers relevant, and is required to publish that it did so. The Guardrails Script is replaced. The new script also begins to enforce two existing guardrails on voting thresholds in full (VT-GEN-01 and VT-GEN-02a); the current mainnet values already comply.
- **Not changed.** The value of any protocol parameter, any voting threshold, the voting powers of any governance body. This governance action does not initiate the Dijkstra hard fork.
- **Who votes.** The CC: two-thirds of members must vote Yes. Delegated Representatives (DReps): Yes votes must represent at least 75% of the active voting stake. Stake Pool Operators (SPOs) do not vote on New Constitution governance actions.
- **Previous New Constitution governance action.** `gov_action1jxne7hynfd7frcczwumd2eggps4kvy0msjztz9t0mutpy870ksgqqp6vp3p` (transaction `91a79f5c934b7c91e3027736d565080c2b6611fb8484b1156fdf16121fcfb410`, index 0), which enacted the current Constitution.

### Technical Evaluation

Intersect's Hard Fork Working Group polled its meeting on 2026-12-15 on the readiness of CAP-12 version 10 for submission as a governance action on the PreProd testnet and on mainnet. Of 22 people present, 15 voted Yes, none voted No, 3 abstained and 4 did not vote. On that result the working group recommended submission, subject to ratification by the Technical Steering Committee, and recorded that feedback from the Security Council would be taken into consideration. On 2026-12-16 the Technical Steering Committee ratified version 11 of CAP-12 conditionally, requiring sign-off from the Security Council and the Parameter Committee (minutes of 2026-12-16, see "References"). On 2026-12-17 the Chair of the Technical Steering Committee recorded on the portal that the ratification was conditional on final agreement by the Security Council and the Parameter Committee. Status of those two conditions: the Parameter Committee voted at its meeting of 2026-12-17 in favour of submitting this governance action. Security Council: its public summary, provided by the Chair of the Technical Steering Committee on 2026-12-18, is quoted below.

The text submitted is version 11, published on 2026-12-16, after the poll. Its differences from version 10 are listed under "Consultation Record".

- Security Council feedback: the Security Council's public summary reads: "Intersect's Security Council has reviewed the proposed amendment and is comfortable that the guardrails are satisfactory if they are properly applied and security-critical updates are checked by independent security experts". Security Council proceedings are not minuted. The amendment does not itself require such a check; item 5 of Article III, Section 1 permits the Constitutional Committee to commission one.
- Parameter Committee review: the Parameter Committee provided a technical review of the first published text on 2026-10-05. On 2026-12-17 it voted in favour of submitting this governance action.
- Approval to submit this governance action: the Technical Steering Committee ratified version 11 of CAP-12 on 2026-12-16, subject to the two conditions described above. The Hard Fork Working Group had recommended submission on 2026-12-15.

#### Testnet Deployments

Testnet submissions of the same Constitution text and Guardrails Script:

* Preview New Constitution governance action was enacted on 20th of December via `gov_action16mtkeyfuaz2esx68gxwpjd8epg5ve4ajy6y564uj77yh7eumg5dqqh3qqup`.

### Scope of the Amendment

The current Constitution is version 2.4, published as file `cardano-constitution-2.txt`. The proposed text is referred to here as "Cardano Blockchain Ecosystem Constitution 3". Its file is named `cardano-constitution-3.txt`, following the sequential numbering set by CIP-0120. The text itself carries no version number. One change is outside Appendix I: a new item 5 in Article III, Section 1, quoted under "Changes to Existing Provisions". All other changes are in Appendix I. The amendment does not alter:

- the Preamble, the Defined Terms, Articles I, II and IV, the existing provisions of Article III, or Appendix II;
- any voting threshold, or the range permitted for any voting threshold;
- the guardrails on Treasury Withdrawals, Hard Fork Initiation, Update Committee, New Constitution, No Confidence or Info actions;
- the bounds of any existing protocol parameter, with three exceptions, each stricter than today:
  - `minFeeRefScriptCostPerByte` must not be zero (MFRS-05), must not be lower than 15 lovelace per byte (MFRS-08, enforced by the Guardrails Script) and must not exceed `txFeePerByte` (MFRS-09). Current mainnet values are 15 and 44 lovelace per byte, so the parameter sits exactly on the new floor and cannot be lowered;
  - `poolRetireMaxEpoch` must not be lower than 1 (PRME-02a, formerly a "should", now enforced by the Guardrails Script). The current mainnet value is 18;
  - `minPoolCost` becomes subject to a joint floor with `minPoolMargin` (MPM-04). The current mainnet value is 170 ada, which is the lowest value MPM-04 allows while `minPoolMargin` is 0. See the "Pool economics" entries below.

New evidence requirements also reach existing parameters. PARAM-08 and MFRS-06 apply to a reduction of `minFeeRefScriptCostPerByte`. After the hard fork, the Leios floors (MEBTS-02, MEBTS-04, MEBEU-M-02, MEBEU-M-04, MEBEU-S-02, MEBEU-S-04) require each Endorser Block limit to be at least the corresponding existing block and transaction limit. An increase to an existing limit above the Endorser Block limit would therefore leave these guardrails unmet unless the Endorser Block limit is raised as well. MEBTS-02 and MEBTS-04 apply only while `maxEndorserBlockTxsSize` is positive. MRST-11 requires `maxRefScriptSizePerTx` to be at least `maxTxSize`. The CC assesses these guardrails; the Guardrails Script cannot check them.

### New Protocol Parameters

The amendment adds 15 protocol parameters. Each range below is inclusive and is enforced on-chain by the Guardrails Script: a Parameter Update governance action that proposes a value outside the range is rejected when it is submitted. Labels such as LLS-01 or MEBTS-10 identify individual guardrails in Appendix I.

**Ouroboros Linear Leios, CIP-0164 (9 parameters).** Under Leios, a Stake Pool that produces a Block (also called a Ranking Block) can announce an Endorser Block, which carries references to additional transactions. A committee of Stake Pools votes to certify each Endorser Block.

- `maxEndorserBlockReferencesSize`: 15,000 to 600,000 bytes
- `maxEndorserBlockTxsSize`: 0 to 12,000,000 bytes
- `maxRefScriptSizePerEndorserBlock`: 1,048,576 to 30,000,000 bytes
- `maxEndorserBlockExecutionUnits` (one parameter, two components): `[memory]` 1 to 7,000,000,000 units; `[steps]` 1 to 2,000,000,000,000 units
- `leiosAnnouncementPeriodLength`: 500 to 2,000 milliseconds
- `leiosVotePeriodLength`: 2,000 to 6,000 milliseconds
- `leiosDiffusionPeriodLength`: 4,000 to 10,000 milliseconds
- `leiosCommitteeSize`: 250 to 2,000 seats
- `leiosQuorumStakeThreshold`: 0.68 to 0.90 (68% to 90% of total active stake)

For `maxEndorserBlockTxsSize` and `maxEndorserBlockExecutionUnits`, the lower end of the script-enforced range is not the lowest value the Constitution permits. A positive `maxEndorserBlockTxsSize` must be at least `maxBlockBodySize` (MEBTS-02), and each component of `maxEndorserBlockExecutionUnits` must be at least the corresponding component of `maxBlockExecutionUnits` (MEBEU-M-02, MEBEU-S-02). At current mainnet settings those floors are 90,112 bytes, 72,000,000 memory units and 20,000,000,000 steps. The Guardrails Script cannot read current parameter values, so the CC assesses these three guardrails. Versions 7 to 10 of CAP-12 also enforced those three numbers in the script; version 11 removed the fixed numbers and kept the relative floors. The author's reason is to avoid difficulty of interpretation if the block size is later reduced.

**Reference-script limits and pricing (4 parameters).**

- `maxRefScriptSizePerTx`: 204,800 to 307,200 bytes
- `maxRefScriptSizePerBlock`: 409,600 to 1,572,864 bytes
- `refScriptCostStride`: 23,040 to 28,160 bytes
- `refScriptCostMultiplier`: 1.2 to 1.5 (a multiplier, no unit)

These 13 parameters are in the Network group and are added to the list of parameters critical to the operation of the blockchain (Appendix I, section 2.1). A later Parameter Update governance action that changes any of them requires approval by the CC, the DReps and the SPOs (PARAM-03a), and normally 90 days between off-chain publication and on-chain submission (PARAM-04a). The Dijkstra ledger places these 13 parameters in both its network group and its security group, and it is the security group that makes the SPO vote a ratification requirement.

**Pool parameters (2 parameters).** A later change requires approval by the CC and the DReps. These two parameters are not in the ledger's security group, so a governance action that changes only them needs no SPO vote.

- `minPoolMargin` (CIP-0023), Economic group: 0 to 0.5 (0% to 50%)
- `maxPledgeLeverage` (CIP-0050), Technical/Security group: unset (null), or 1 to 10,000

"Technical/Security" is the name of the Constitution's parameter group and does not by itself imply an SPO vote. A Parameter Update governance action that changes several parameters must meet the requirements of each.

The ranges are outer limits within which governance may act. They are not planned settings, and ratifying this governance action approves no parameter value. CAP-12 notes that Leios is funded from the Cardano Treasury through the governance action "IO: Consensus Initiative", which includes a parameter graduation plan; each step of such a plan is a separate Parameter Update governance action, decided on its own evidence and with an SPO vote. The upper limits for `maxEndorserBlockTxsSize` and `maxEndorserBlockExecutionUnits` are the values that Table 7 of CIP-0164 reports as feasible in simulation. The Chair of the Technical Steering Committee noted in consultation that these values are beyond anything benchmarked so far; each increase towards them requires its own benchmarks. The amendment also recommends a largest change per epoch for each Endorser Block limit (MEBRS-06: 120,000 bytes; MEBTS-06: 1,000,000 bytes; MRSEB-07: 8,000,000 bytes; MEBEU-M-07: 1,800,000,000 units; MEBEU-S-07: 450,000,000,000 units). These are "should" guardrails assessed by the CC. The ranges are derived in the Dijkstra protocol-parameter specification, version 2.2 (see "References"). The author states that the ranges are set from what the protocol can support, as given in CIP-0164 Table 7, Cardano Ledger ADR-9, CIP-0023 and CIP-0050, and are then checked against measurements: the Leios benchmark reports, in particular the runs of 2026-12-01 (100 kB and 1 MB) and 2026-12-02 (308 kB and 2 MB), and the Leios technical feasibility report of 2026-11-23. The author's account of the evidence and reasoning behind each range is published as "Dijkstra guardrails: where they come from" (see "References"). Benchmarks to date were run on node versions earlier than the Protocol Version 12 release. The author states that the initial parameter settings will be benchmarked on the final node before the hard fork.

In addition to the ranges, the amendment defines guardrails that depend on the state of the chain or on evidence. The Guardrails Script cannot check them, so the CC assesses them. The principal ones are:

- **Leios timing (LLS-01 to LLS-03).** The three timing parameters are constrained jointly. Three times `leiosAnnouncementPeriodLength` plus `leiosVotePeriodLength` must exceed the measured Endorser Block diffusion time (LLS-01). Adding `leiosDiffusionPeriodLength`, the total must be long enough for a certified Endorser Block to reach all honest nodes (LLS-02). That total, rounded up to whole slots, must be lower than the expected number of slots between Blocks (LLS-03). At the current active slot coefficient (0.05) and slot length (1 second) that expectation is 20 slots, so the total must not exceed 19 seconds.
- **Leios committee and quorum (LCS-04, LCS-07, LQST-05 to LQST-07).** The stake held by the seated committee must exceed the quorum by at least 10 percentage points under the prevailing stake distribution, and the two parameters must be evaluated together.
- **Capacity increases (NETWORK-03, MEBTS-05, MEBTS-08, MEBTS-09).** An increase to an Endorser Block limit must be supported by benchmark results for the resulting configuration, included or referenced when the governance action is submitted (NETWORK-03). An increase to `maxEndorserBlockTxsSize` must be supported by a published benchmark showing that Endorser Blocks are validated within the voting window and certified at the expected rate (MEBTS-09), and should be justified by observed utilisation, expected demand and the cost to SPOs, including any increase in the hardware or network bandwidth they need (MEBTS-08). Any change that sets `maxEndorserBlockTxsSize` to a positive value, including a restoration after deactivation, must be confirmed by benchmarking with an Endorser Block that uses all the bytes the limit allows (MEBTS-05).
- **Temporary deactivation of Leios (MEBTS-10).** `maxEndorserBlockTxsSize` may be set to zero only to deactivate Leios temporarily in response to an issue attributable to Leios that puts the liveness, security or normal operation of Cardano at risk. The proposal must identify who assessed the incident and give the evidence. A restoration proposal must follow without undue delay once the risk is resolved.
- **Temporary deactivation: procedure.** Deactivation under MEBTS-10 is itself a Parameter Update governance action on a critical parameter. It requires approval by the CC, the DReps and the SPOs and takes effect at an epoch boundary after ratification, so it is an orderly deactivation path and not an immediate emergency stop. The position changed during consultation: version 3 of CAP-12 permitted a value of zero, versions 5 and 6 prohibited it, and versions 7 to 11 permit it under these conditions. On 2026-11-18 the Technical Steering Committee voted, with 4 in favour, none against and 2 abstentions, to recommend allowing 0 as a valid exception outside the normal range for the Endorser Block size, as a protocol-level off switch, acknowledging that it may require manual verification by the Constitutional Committee (minutes of 2026-11-18, see "References").
- **Reference-script protection (PARAM-08, MFRS-06, MFRS-07, MFRS-09, MRST-08).** A change that lowers `minFeeRefScriptCostPerByte` or `refScriptCostMultiplier`, increases `refScriptCostStride`, or increases `maxRefScriptSizePerTx`, `maxRefScriptSizePerBlock` or `maxRefScriptSizePerEndorserBlock` must demonstrate that reference-script denial-of-service protection is preserved (PARAM-08). `maxRefScriptSizePerTx` must not be decreased, so that funds locked by scripts supplied as reference scripts remain spendable (MRST-08).
- **Pool economics: joint floor (MPM-04).** After any change to `minPoolCost` or `minPoolMargin`, the resulting values must satisfy (`minPoolCost` / 170) + (`minPoolMargin` / 0.04) >= 1, with `minPoolCost` in ada and `minPoolMargin` as a fraction between 0 and 1. The description of `minPoolMargin` states the consequence in words: a Parameter Update must not result in both being zero.
- **Pool economics: effect of the joint floor.** While `minPoolMargin` is 0, `minPoolCost` cannot be set below its current value of 170 ada. `minPoolCost` can reach 0 only if `minPoolMargin` is at least 0.04 (4%). A `minPoolCost` of 75 ada would require a `minPoolMargin` of at least about 0.0224 (2.24%); 75 ada is the value proposed in a Parameter Update governance action that Intersect submitted in epoch 646 and that expired (`gov_action14dr5yg75pchr2sz42djtuflpvx5qnsek29qg7s7cft8lzrqt5vrqqtqntpk`).
- **Pool economics: origin of the formula.** The formula was proposed in consultation by SPO participants and adopted in version 7 of CAP-12. The Chair of the Technical Steering Committee and one SPO participant objected that 170 ada and 4% are today's values and should not be fixed in the Constitution. The author replied that the constants anchor the floor at today's starting point, so that a series of small reductions cannot lower both fees, and do not claim that the two fees are equivalent. No separate analysis supports the constants 170 ada and 4%. The author states that they are today's values: 170 ada has been the value of `minPoolCost` since epoch 445, and 4% is the stake-weighted median of registered pool margins. `minPoolMargin` does not exist before the hard fork. Whether MPM-04 applies to `minPoolCost` between enactment of this amendment and the hard fork is for the CC to assess. The author's position is that it does: MPM-04 covers "A Parameter Update that changes *minPoolCost*, *minPoolMargin*, or both", and the author treats a parameter that does not yet exist as a margin of 0, so that `minPoolCost` must stay at or above 170 ada until the hard fork. The source is the text of MPM-04 and of the `minPoolMargin` description; no other source is recorded.
- **Pool economics: notice and frequency (MPM-05, MPM-06, MPL-05, MPL-06).** An increase to `minPoolMargin` (MPM-05), and a change that first sets, lowers or unsets `maxPledgeLeverage` (MPL-05), should be announced at least 18 epochs (approximately 3 months) in advance with a rewards analysis. `minPoolMargin` must not change more than once in any 36-epoch period (MPM-06), and the same limit applies separately to `maxPledgeLeverage` (MPL-06); 36 epochs is approximately 6 months.

### Changes to Existing Provisions

The amendment is not purely additive. The following existing provisions change, each for the reason given.

- **Article III, Section 1 (Constitutional Committee, Role and Scope).** Change: a new item 5 is added after item 4: "In deciding whether a governance action complies with this Constitution, including the Cardano Blockchain Guardrails Appendix, the CC may consult, or commission analysis from, any party it considers relevant, and shall publish that it did so." Items 1 to 4 are unchanged, including item 4, which limits the CC to voting on the constitutionality of governance actions. Reason given by the author: it lets the CC bring in whatever expertise it needs to assess evidence-based guardrails, without making any governance action depend on a named assessor. The item applies to every governance action. It is the only change outside Appendix I, and was added in version 10 of CAP-12.
- **Definition of "Block" (Appendix I, section 1).** Change: text appended saying that under Leios a Block is also called a Ranking Block, and that "Block" does not mean an Endorser Block unless stated. Definitions of Endorser Block, Leios Committee and Leios Certificate are added. Reason: Leios introduces a second kind of block, and existing guardrails that refer to a Block must keep their present meaning.
- **Definition of "Protocol Parameters".** Change: sentence appended saying that some parameters may be unset (null). Reason: `maxPledgeLeverage` is the first parameter that a Parameter Update governance action can set to null.
- **Definition of "Benchmarking".** Change: sentence appended saying that, where Leios is active, benchmarking must also show that the Leios timing requirements are met without degrading Block diffusion and adoption. Reason: the existing definition measures Block diffusion only.
- **Definition of "Reverting Changes".** Change: text appended saying that an update that only restores a parameter's previous value is exempt from notice, frequency and rate-of-change guardrails where the change being reverted has caused problems, and must be accompanied by evidence. Reason: the new notice and frequency guardrails must not prevent a harmful change from being undone. The exemption applies to every parameter in Appendix I, including parameters already listed, and is wider than the existing exception in PARAM-04a and PARAM-06a, which covers only Severity 1 and Severity 2 network issues. Whether its conditions are met is assessed by the CC.
- **PARAM-07 and PARAM-08 (new, placed after PARAM-02a).** Change: under PARAM-07, the guardrails of each nullable parameter must say whether it may be set to null; if they do not, the Guardrails Script rejects a null value. PARAM-08 sets the evidence required when a Parameter Update relaxes reference-script protection, and reaches the existing parameter `minFeeRefScriptCostPerByte`. Reason: PARAM-07 sets the default for `maxPledgeLeverage` and for any nullable parameter added later; PARAM-08 spans two parameter groups. PARAM-02a keeps its label because its text is unchanged.
- **MPC-03 becomes MPC-03a.** Change: `minPoolCost` should be set in conjunction with `minPoolMargin`, considering the economic cost of operating a pool. Reason: CIP-0023 allows a margin floor to take over part or all of the role of the fixed-cost floor, and the former wording could have been read as making that transition unconstitutional.
- **`minFeeRefScriptCoinsPerByte` is renamed `minFeeRefScriptCostPerByte`; MFRS-01 to MFRS-04 become MFRS-01a to MFRS-04a; MFRS-05 to MFRS-09 are new.** Change: the name now matches the ledger, in the heading, the two list entries and the guardrails. The description defines the parameter as the base (first-tier) fee. MFRS-01a states the unit of the existing ceiling (1,000 lovelace per byte). New guardrails: MFRS-05, MFRS-08 and MFRS-09, described under "Scope of the Amendment"; and the fee multiplied by the per-Block and per-Endorser-Block reference-script limits must not fall below the denial-of-service cost established by benchmarking (MFRS-06, MFRS-07). Reason: once the stride, multiplier and size limits are governable, the base fee is what protects against denial of service, so it needs a floor.
- **NETWORK-02 becomes NETWORK-02a; NETWORK-03 is new.** Change: the Leios parameters are declared directly correlated with each other and with the existing block limits that set their floors, so they may change together in one epoch when benchmarking confirms the combined change. Reason: NETWORK-02 advises changing one network parameter per epoch, which would prevent coherent Leios changes.
- **PRME-02 becomes PRME-02a.** Change: "should not be lower than 1" becomes a script-enforced "must not be lower than 1". Reason: the Dijkstra ledger rejects a value of 0 for `poolRetireMaxEpoch`, under which no pool could retire, and the guardrail now matches the ledger. This change does not arise from a new parameter.
- **Lists in Appendix I, sections 2.1 and 9.** Change: the new parameters are added to the critical-parameter list where applicable and to their parameter groups. In section 9, the network group entries for `maxTxExecutionUnits` and `maxBlockExecutionUnits` now name both components (`[steps/memory]`) where they named only `[steps]`. Reason: required for the correct thresholds and the SPO vote to apply to the new parameters; the section 9 correction matches section 2.1 and the existing memory guardrails.
- **Four section headings.** Change: "Plutus Script Execution Prices" becomes "Plutus Execution Prices"; "Transaction fee per byte for a reference script" becomes "Reference script fee per byte"; "Memory Unit Limits" becomes "Memory Limits"; "DRep and SPO Governance Action Thresholds" becomes "Voting Thresholds". No guardrail text and no parameter identifier changes. Reason: the constitution file specification (CIP-0120) limits each line to 80 characters, and these heading lines exceeded it.

Where the text of a guardrail changes, its previous label (MPC-03, MFRS-01 to MFRS-04, NETWORK-02, PRME-02) is retired and will not be reused, as Appendix I requires. The labels LQST-01 and LQST-02 are not used by the amendment, and no guardrail with those labels has been enacted.

### Guardrails Script

This is the first New Constitution governance action to replace the Guardrails Script. The current script hash is `fa24fb305126805cf2164c161d852a0e7330cf988f1fe558cf7d4a64`. The proposed script hash is `e623a8691d4dbff81fac6c1c231d0482f1f20a9e6afe4d021b104977`.

Appendix I marks each guardrail with a symbol: (y) means the Guardrails Script can enforce it, (x) means the script cannot, and (~) means the script cannot at present for a stated reason. The proposed script is built to enforce the guardrails marked (y) in the amended Appendix I and no others. Guardrails marked (x) or (~) cannot be checked by the automated Guardrails Script and remain for the CC to assess.

The Guardrails Script is executed for every Parameter Update and Treasury Withdrawals governance action, when the action is submitted. If a defect were found in the proposed script after enactment, correcting it would require a further New Constitution governance action. The evidence supporting the assessment required by NEW-CONSTITUTION-02 is:

- **Source and configuration.** Pull request 8100 in the IntersectMBO/plutus repository, "Guardrail: configure the Dijkstra constitution draft v11". The hash above is the one stated in that pull request, built with GHC 9.6.7. The pull request was merged on 2026-12-17 as commit 3aa9fa516d6a741bd9cf4eb286120101e9780160. The guardrail configuration and the compiled-script reference file in the merged commit are identical to those in commit e682e7c605, from which the script test report was built; the commits added after it change documentation, tests and the description text of the script file. Reproduction of the hash from the merged commit: on 2026-12-17 the CAP editor compiled the script from commit 3aa9fa516d6a741bd9cf4eb286120101e9780160 with GHC 9.6.7, following the build instructions in the repository, and obtained the same hash (see "References").
- **Comparison with the current configuration.** The pull request adds checks for the 15 new parameters and changes the checks on four existing ones. Two of the four follow from this amendment: `poolRetireMaxEpoch` must be at least 1 (PRME-02a), and `minFeeRefScriptCostPerByte` must not be zero and must be at least 15 lovelace per byte (MFRS-05, MFRS-08). The other two begin to enforce existing guardrails whose text this amendment does not change: the SPO voting threshold for security-group parameters must be in the range 51% to 75% (VT-GEN-02a; the current script accepts 50% to 100%), and the DRep voting threshold for Treasury Withdrawals must be more than 50% (VT-GEN-01; the current script accepts exactly 50%). The current mainnet values, 51% and 67%, lie within both. No other check is changed; the remaining differences are comments. Independent confirmation of this comparison: none recorded. The author states that the script applies no checks to Treasury Withdrawals governance actions and always succeeds for them, that this is unchanged, and that the test-network suite in the script test report covers them.
- **Tests.** The script test report, on the script built from plutus commit e682e7c605, records three test suites with no failures: 1,939 tests in the plutus test suite; 535 proposals submitted to local Conway (Protocol Version 11) and Dijkstra (Protocol Version 12) test networks with the script as the constitution script, of which 18 were refused by the ledger before reaching the script, as expected; and 235 transactions built with cardano-cli and evaluated offline. Run against the current mainnet script, 201 of the 235 transactions receive the same verdict and 34 differ: 26 are newly accepted, being changes to the Dijkstra parameters, which the current script rejects, and 8 are newly rejected under the four changed checks described above. The tests accept a value at each (y) bound and reject the first value beyond it, including null, 1 and 10,000 for `maxPledgeLeverage`, and 0 and 12,000,000 bytes for `maxEndorserBlockTxsSize`, with 12,000,001 bytes rejected. Archived test report: (ipfs://bafybeihep5xh2jcsba4747vjyk5y5gvten6jtgnlemcyq2zc37ar5rgr3e).
- **Independent security review or audit of the script.** None. The script has had code review in the pull request only.

### Effect of Enactment

- The new Constitution anchor and Guardrails Script hash take effect at the epoch boundary following ratification.
- In accordance with the ledger rules, once a New Constitution governance action is ratified, no further governance action is ratified at that epoch boundary. The others are considered again at the next boundary; a governance action in the last epoch of its lifetime expires.
- Parameter Update and Treasury Withdrawals governance actions submitted after enactment must reference the new Guardrails Script hash; the ledger rejects any other hash at submission. Governance actions of these types that are already pending at enactment were checked against the current script when they were submitted. The ledger does not check the hash again at ratification, so they remain eligible. Under Appendix I, the guardrails that apply to a governance action are those in force when it was submitted.
- Item 5 of Article III, Section 1 applies from enactment, to the CC's assessment of every governance action.
- The new parameters exist only from the Dijkstra hard fork. Enacting this amendment before the hard fork changes no parameter value.
- The amended guardrails on existing parameters and the amended definitions, including the exemption under "Reverting Changes", apply to governance actions submitted after enactment, with one point left to the CC to assess: whether MPM-04 applies to `minPoolCost` before the hard fork, on which the author's position is recorded under "Pool economics". They are listed under "Scope of the Amendment" and "Changes to Existing Provisions".

### Voting and Thresholds

The thresholds are given under "Summary of the Vote". SPOs have no on-chain vote on this governance action or on the guardrails it defines: under the ledger rules (CIP-1694), SPOs do not vote on any New Constitution governance action.

SPO approval is required for each later Parameter Update governance action that changes any of the 13 new Leios and reference-script parameters. It is not required for `minPoolMargin` or `maxPledgeLeverage`, as is already the case for `minPoolCost` and `poolPledgeInfluence`. For these two parameters the amendment relies on notice, analysis and frequency guardrails (MPM-05, MPM-06, MPL-05, MPL-06). None of the four is enforced by the Guardrails Script, so the CC assesses them. The notice and analysis guardrails (MPM-05, MPL-05) are "should" guardrails; the frequency limits (MPM-06, MPL-06) are "must" guardrails. Whether changes to pool-economics parameters should require SPO approval was raised in consultation with reference to CAP-10, a separate proposal, and is not addressed by this amendment.

A Yes vote does not approve any parameter value or any future Parameter Update governance action, each of which remains subject to its own vote. The CC votes on constitutionality only. A New Constitution governance action replaces the whole text and script, so the guardrails and the new item in Article III cannot be voted on separately.

CC members and DReps are encouraged to attach a rationale to their vote.

### Constitutionality Checklist

- **Article I, Section 1.** The Tenets are unchanged. This governance action changes no parameter value, fee or reward, so it has no direct effect on transactions, costs or rewards. The guardrails it adds constrain later Parameter Update governance actions, each of which is itself evaluated against the Tenets.
- **Article I, Section 2.** Where a guardrail in the text differs from its on-chain implementation, the on-chain version prevails until corrected. To avoid any such difference, the Guardrails Script is replaced in the same governance action as the text. The proposed script also removes two existing differences, described under "Guardrails Script" (VT-GEN-01, VT-GEN-02a). No inconsistency between the final text and the final script is known. The author states that in all three test suites no verdict of the proposed script differed from the version 11 text.
- **Article II, Section 3(2).** Governance roles held by Intersect that require disclosure: none. Intersect is not a DRep, a Stake Pool Operator or a member of the Constitutional Committee.
- **Article II, Section 6.** This governance action follows the CIP-108 metadata format. Its anchor is a URL and hash of an immutable document hosted on IPFS, containing a title, abstract, justification and supporting materials. The Constitution text anchored by this governance action is the current Constitution with the 24 revisions of CAP-12 version 11 (2026-12-16) applied, laid out to CIP-0120. Confirmation that the anchored file reproduces version 11 exactly: Intersect compared the file with version 11 on 2026-12-17. Applying the 24 revisions of version 11 to the current Constitution reproduces the wording of the file exactly; the only other differences are layout. The file's blake2b-256 hash is `0caef103dc5996c6308e1cceb3911825d480fa552676277ef66b7481faea7cc2`, the hash recorded in the Guardrails Script pull request for the text the script was built against. Every change to an existing provision is listed with its reason under "Changes to Existing Provisions", and a full comparison with the current Constitution is provided in the references.
- **Article III, Sections 1 and 4.** The new item 5 of Section 1 gives the CC a permission and a duty. It does not alter item 4, under which the CC is limited to voting on the constitutionality of governance actions, and it does not transfer any decision to the party consulted. The duty to publish is in line with Section 4(1), under which CC processes shall be transparent. The item requires the CC to publish that it consulted or commissioned analysis. It does not say what else must be published, and it does not address how commissioned analysis is paid for.
- **Article IV, Section 1.** Amendments to the Constitution, including Appendix I, require an on-chain governance action supported by at least 65% of the active voting stake. This applies to the new item in Article III and to the changes in Appendix I alike, and Appendix I sets no different threshold for any guardrail amended here. The threshold enforced on-chain is higher: `dvtUpdateToConstitution` = 0.75 (75%), and that is the threshold this governance action must meet.
- **Appendix I, "Amending, Adding or Deprecating Guardrails".** Every new guardrail has a label that has not been used in any enacted version of the Constitution. Every guardrail whose text changes has a new label, and its previous label is retired. Two changes alter how existing guardrails operate without changing their text, so those guardrails keep their labels: the "Reverting Changes" exemption qualifies the existing notice, frequency and rate-of-change guardrails (for example PARAM-04a, PARAM-06a, NETWORK-01 and ME-05), and PARAM-07 qualifies PARAM-02a for nullable parameters. This governance action is itself assessed against the guardrails in force when it is submitted, which are those of the current Constitution.

### Consistency with Guardrails

The relevant guardrails in the Cardano Constitution are:

* **HARDFORK-05:** "Any new updatable protocol parameters that are introduced with a hard fork must be included in this Appendix and suitable guardrails defined for those parameters"
* **HARDFORK-06:** "Settings for any new protocol parameters that are introduced with a hard fork must be included in the appropriate Genesis file"
* **HARDFORK-07:** "Any deprecated protocol parameters must be indicated in this Appendix"
* **NEW-CONSTITUTION-01a:** "A New Constitution or Guardrails Script governance action must be submitted to define any required guardrails for new parameters that are introduced via a Hard Fork governance action"
* **NEW-CONSTITUTION-02:** "If specified, the new Guardrails Script must be consistent with this Constitution"
* **VT-CON-01:** ""New Constitution" action thresholds must be in the range 65%-90%"

The Guardrails Script is executed only for Parameter Update and Treasury Withdrawals governance actions, so none of these guardrails is checked by the automated Guardrails Script for this governance action.

- **Consistency with HARDFORK-05.** This guardrail applies to the Hard Fork Initiation governance action for Protocol Version 12, which this governance action is intended to precede. Each of the 15 parameters listed above is included in Appendix I with guardrails. The Dijkstra ledger source (IntersectMBO/cardano-ledger, main branch, parameter definitions last changed on 2026-12-12) defines eight further protocol parameters that this amendment does not name. Six are Ouroboros Peras parameters: `perasMinCandidateBlockAge`, `perasHealingFactor`, `perasCertBoost`, `perasTargetCommitteeSize`, `perasBootstrapRound` and `perasQuorumThresholdSafetyMargin`. They were removed from CAP-12 in version 4, on the recommendation of the Parameter Committee, to be covered by a separate amendment before Peras is activated. Two are reference-input fee coefficients: `refInputsCostPerMultiAssetByte` and `refInputsCostPerDatumByte`. No version of CAP-12 and no comment in its discussion mentions them. Under PARAM-01, and under the proposed Guardrails Script, none of the eight can be changed by a Parameter Update governance action until a later amendment names them. Whether all eight are present in the ledger release proposed for Protocol Version 12: the author states that the release is expected to be cardano-ledger-dijkstra 0.5.0.0 or later. Version 0.5.0.0 (2026-11-04, cardano-ledger commit 95b369053f) includes all eight in its parameter-update definition, as keys 49 to 56. They are not active and cannot be updated during Protocol Version 12. How HARDFORK-05 is met for them before the Hard Fork Initiation governance action is submitted: for the six Peras parameters, the Technical Steering Committee minutes of 2026-10-14 and 2026-10-28 treat the Peras guardrails as work for Protocol Version 13, to be covered by a separate amendment. For the two reference-input fee coefficients: the author states that they are present in the ledger but inactive during Protocol Version 12, are planned to become active at Protocol Version 13, and are to be added to the Constitution at that point.
- **Consistency with HARDFORK-06.** This governance action sets no parameter value. This guardrail applies to the Hard Fork Initiation governance action, before which the genesis file is to be published. No mainnet genesis file has been published, so the genesis values of the new parameters cannot yet be checked against the guardrails defined here. The author states that the initial settings are still being finalised.
- **Consistency with HARDFORK-07.** Protocol parameters deprecated by the Dijkstra hard fork: none. The Dijkstra ledger source (IntersectMBO/cardano-ledger, main branch) retains every current protocol parameter.
- **Consistency with NEW-CONSTITUTION-01a.** This governance action defines the guardrails required for the 15 parameters it covers.
- **Consistency with NEW-CONSTITUTION-02.** The proposed script is intended to be consistent with the amended Constitution in three respects: it enforces every guardrail marked (y); it leaves unchanged the checks on Treasury Withdrawals governance actions and on parameters that this amendment does not touch, apart from the two corrections described under "Guardrails Script"; and it rejects a change to any parameter not named in Appendix I (PARAM-01). The evidence for each is listed under "Guardrails Script".
- **Consistency with VT-CON-01.** The New Constitution threshold is not changed. The current setting of 75% is within the permitted range.

### Consultation Record

The amendment was prepared through the Constitutional Amendment Portal, a public process for constitutional amendments facilitated by Intersect's Civics Committee. This record sets out how the text was developed and reviewed, with reference to the openness and transparency that Article II, Section 2(7) requires of on-chain governance.

- **2026-10-01.** The text of the amendment was published as CAP-12, authored by Carlos Lopez de Lara (Input Output), and opened for consultation.
- **2026-10-05.** Intersect's Parameter Committee provided a technical review. Further reviews by the Chair of the Technical Steering Committee followed on later versions.
- **2026-10-21.** Version 4. On the recommendation of the Parameter Committee, the Ouroboros Peras parameters were removed from CAP-12 for a separate amendment.
- **2026-10-23.** Public call "Dijkstra Rollout - Constitutional update and guardrails".
- **2026-11-30.** Version 7. It filled the numeric values that earlier versions had left pending.
- **2026-12-01.** At the Hard Fork Working Group meeting, none of the 26 attendees raised concerns about submitting the Constitution and Guardrails Script on the DijkstraNet and Preview testnets. This item concerned the testnets only.
- **2026-12-08.** Versions 8 and 9. No numeric value changed. The author confirmed on the portal that the guardrail values were final. The Hard Fork Working Group recorded the aim of submitting this governance action on mainnet before Christmas.
- **2026-12-09.** The Chair of the Technical Steering Committee posted a review of version 9 in eight comments. The author and one other participant replied on 2026-12-10 and 2026-12-11.
- **2026-12-15.** Version 10. It added item 5 of Article III, Section 1; added to the description of `minPoolMargin` the sentence that both pool fee floors must not be zero; and changed four limits enforced by the Guardrails Script: the maximum of `maxRefScriptSizePerBlock` (from 2,097,152 to 1,572,864 bytes), the range of `refScriptCostStride` (from 20,480-25,600 to 23,040-28,160 bytes) and the maximum of `refScriptCostMultiplier` (from 1.25 to 1.5). These limits draw on benchmarks that have not been published. On the same day the Chair of the Technical Steering Committee posted a further comment stating that CAP-12 should not be marked ready on the version 9 text and listing six open points, and the Hard Fork Working Group held its readiness poll on version 10 (see "Technical Evaluation").
- **2026-12-16.** Version 11, the final text. Compared with version 10 it removed three limits that the Guardrails Script would have enforced (see "New Protocol Parameters") and renumbered MEBTS-09 to MEBTS-11 as MEBTS-08 to MEBTS-10; added "and adoption" to the definition of Benchmarking and a matching condition to MEBRS-05; and added hardware and network bandwidth to the costs that MEBTS-08 asks a proposal to consider. The Technical Steering Committee ratified version 11 of CAP-12 with conditions (see "Technical Evaluation"). The CAP editor marked CAP-12 ready and closed the discussion.

CAP-12 had 11 published versions between 2026-10-01 and 2026-12-16. The changes in versions 4 to 9 are recorded in the author's change notes. Versions 10 and 11 have no change note from the author; their changes are recorded in the CAP editor's notes of 2026-12-15 and 2026-12-16 and are listed above. The amendment was a standing item at the weekly Hard Fork Working Group meetings.

Intersect's Civics Committee discussed CAP-12 at its meetings of 2026-10-15 and 2026-12-03. On 2026-12-03 it voted, with 6 in favour and 1 against, to recommend that this governance action be submitted no sooner than early January, after the holiday break, on the ground that submission over the holidays risks missing the 75% DRep threshold within the governance action lifetime of 6 epochs. On 2026-12-15 the Hard Fork Working Group recommended submission in epoch 675 (2026-12-20 to 2026-12-25), and the Technical Steering Committee ratified version 11 of CAP-12 with conditions on 2026-12-16.

The portal records 82 comments from 10 participants, including DReps, SPOs, the author of CIP-0050 and members of Intersect committees. Two comments had no reply from the author when the discussion closed. The first is the comment of 2026-12-15 by the Chair of the Technical Steering Committee; the CAP editor's closing note records that the points in it that version 11 does not adopt were discussed at the Hard Fork Working Group meeting of 2026-12-15, before the poll. The second is a comment of 2026-12-16 on the `minPoolMargin` text, received after the poll; the CAP editor replied that the text stays as it is and that the points can be taken up in a later amendment. The last of the 82 comments was posted on 2026-12-17 by the Chair of the Technical Steering Committee, after CAP-12 was marked ready. It states no concerns about the script logic, asks that the script source, test report, specification and supporting evidence be fixed at recorded versions before submission, and lists points to be addressed through the hard-fork gates and a later amendment. It had no reply when the CAP editor completed the editor review on 2026-12-17. The full discussion, every version of the text and the audit trail remain available on the portal.

Disclosure of roles: the author of CAP-12 is the product manager for Leios at Input Output. The technical reviews were provided by Intersect's Parameter Committee and by the Chair of Intersect's Technical Steering Committee. The CAP editor, who marked CAP-12 ready and closed its discussion, acts for the Constitutional Amendment Portal, which is facilitated by Intersect's Civics Committee. Intersect is the submitter of this governance action.

Points on which the final text differs from what reviewers proposed are recorded in the CAP-12 discussion on the portal and in the archived consultation record (see "References").

Acknowledgements: CAP-12 went through 11 versions in two and a half months, and each version was shaped by those who took part. Carlos Lopez de Lara authored it. Thomas Lindseth, Kevin Hammond, Sebastian, Cerkoryn, Seun, SIPO, Pepsi, Ken Erik Olmheim and Tom [NIMUE] contributed through the Constitutional Amendment Portal; their comments are in the archived consultation record (see "References"). Chris [STR8] worked with the author on `minPoolCost` and `minPoolMargin` outside the portal. Intersect's Parameter Committee, Civics Committee, Hard Fork Working Group and Technical Steering Committee reviewed the amendment.

### Reversion Plan

This change can be reversed only by a further New Constitution governance action, which requires the same CC and DRep thresholds as this one. Such a governance action can restore the previous Guardrails Script hash and the previous provisions of Appendix I, and remove item 5 of Article III, Section 1. Because Appendix I does not allow a retired label to be reused, the restored guardrails would need new labels, so the restored text would not be identical to the current Constitution. A reversion would not undo any parameter change enacted in the meantime: under PARAM-01 the new parameters could no longer be changed and would keep the values in force at that time. If the Dijkstra hard fork had already taken place, HARDFORK-05 would no longer be satisfied.

### Matters Left for Separate Amendments

Five changes reach beyond the new parameters and are listed under "Changes to Existing Provisions": item 5 of Article III, Section 1 applies to every governance action, the reversion exemption applies to every parameter in Appendix I, PRME-02a aligns an existing guardrail with the Dijkstra ledger, the section 9 list names both components of two existing limits, and four section headings are shortened. The following were raised in consultation and are left for separate amendments:

- guardrails for the Ouroboros Peras parameters, to be defined before Peras is activated by a later intra-era hard fork;
- an independent assessment requirement for changes to existing critical parameters, which the Chair of the Technical Steering Committee recorded support for, as a separate amendment;
- the constants in MPM-04 and the sentence in the description of `minPoolMargin` about how the parameter is introduced, which the CAP editor recorded on 2026-12-16 can be taken up in a later amendment;
- adding `executionUnitPrices` and `maxTxExecutionUnits` to the list of critical parameters, requested by the Chair of the Technical Steering Committee and deferred by the author (change note for version 6, 2026-11-24) to a separate update coordinated with the ledger changes needed to enforce the SPO vote;
- a rewards analysis requirement and a frequency limit for `minPoolCost`, drafted by the author for a separate update (change note for version 6, 2026-11-24).

## References

- [Proposed Cardano Constitution (text submitted with this governance action)](ipfs://bafkreiegaucyv3cvg7kleoc4aokdtq4wdosif32fqva2eg4kz4sknsjchi)
- [Comparison of the proposed Constitution with the current Constitution](ipfs://bafybeidp7x4ffffc22udywimjmzgyjig3uk7kf65r7cl7vh72jpnuebsti)
- [Cardano Constitution v2.4 (current)](ipfs://bafkreieyuknozbtewyurfqoagvplvykadn6a4u6wglupavdz46bbsnnl6e)
- [CAP-12: Dijkstra era parameters (Constitutional Amendment Portal)](https://cap.intersectmbo.org/#/detail/12)
- [Archive of the CAP-12 consultation record](ipfs://bafybeih63g4z236ciq7evp3tk2bzm3p2pely755ymze4dn5xhh434ec3ey)
- [Guardrails Script implementation and tests (IntersectMBO/plutus pull request 8100)](https://github.com/IntersectMBO/plutus/pull/8100)
- [Guardrails Script test report](ipfs://bafybeihep5xh2jcsba4747vjyk5y5gvten6jtgnlemcyq2zc37ar5rgr3e)
- [Guardrails Script hash reproduction report](ipfs://bafybeiclhcshdjv7ysbsyqrpi724zanskkvfeijzijakakvgvtfwevaaha)
- [Dijkstra protocol-parameter specification](ipfs://bafkreih3oehs5ofyodglashtrcgnliw66bwyegopdee2l64jk7b7ryubky)
- [Dijkstra protocol-parameter specification, version 2.2 (GitHub, commit f064ea3)](https://github.com/CarlosLopezDeLara/dijkstra-constitution-update/blob/f064ea3f80b97747effdfab00e8bb5da7efcecbe/README.md)
- [Dijkstra guardrails: where they come from (author's account of the evidence behind the parameter ranges)](ipfs://bafkreigzd5owx3obj72xwj7w7gvycmpxqlwhqpy67jw4zp6qzilqqs5mmm)
- [Leios benchmark report, 2026-12-01 (100 kB and 1 MB)](https://leios.cardano-scaling.org/benchmarks/leios-100k1m-374B-2026-12-01.html)
- [Leios benchmark report, 2026-12-02 (308 kB and 2 MB)](https://leios.cardano-scaling.org/benchmarks/leios-308k2m-374B-2026-12-02.html)
- [Leios technical feasibility report, 2026-11-23](https://leios.cardano-scaling.org/docs/development/feasibility-report/d7465e086d18cd7c8b08e959e3a057e5d3e8ad5f/)
- [CIP-0164 | Ouroboros Linear Leios](https://cips.cardano.org/cip/CIP-0164)
- [CIP-0023 | Fair Min Fees](https://cips.cardano.org/cip/CIP-0023)
- [CIP-0050 | Pledge Leverage-Based Staking Rewards](https://cips.cardano.org/cip/CIP-0050)
- [CIP-0120 | Constitution specification](https://cips.cardano.org/cip/CIP-0120)
- [Cardano Ledger ADR-9: reference-script fees](https://github.com/IntersectMBO/cardano-ledger/blob/master/docs/adr/2024-08-14_009-refscripts-fee-change.md)
- [Dijkstra upgrade overview (Cardano Upgrades)](https://cardanoupgrades.docs.intersectmbo.org/dijkstra-era-upgrade/dijkstra-upgrade-overview)
- [Hard Fork Working Group Meeting 2026-11-17](https://cardanoupgrades.docs.intersectmbo.org/general/hard-fork-working-group-meeting-minutes/17th-november-2026)
- [Hard Fork Working Group Meeting 2026-12-01](https://cardanoupgrades.docs.intersectmbo.org/general/hard-fork-working-group-meeting-minutes/1st-december-2026)
- [Hard Fork Working Group Meeting 2026-12-08](https://cardanoupgrades.docs.intersectmbo.org/general/hard-fork-working-group-meeting-minutes/8th-december-2026)
- [Hard Fork Working Group Meeting 2026-12-15](https://cardanoupgrades.docs.intersectmbo.org/general/hard-fork-working-group-meeting-minutes/15th-december-2026)
- [Technical Steering Committee Meeting 2026-10-14](https://committees.docs.intersectmbo.org/intersect-technical-steering-committee/meeting-minutes/2026-tsc-meeting-minutes/meeting-minutes-october-14-2026)
- [Technical Steering Committee Meeting 2026-10-28](https://committees.docs.intersectmbo.org/intersect-technical-steering-committee/meeting-minutes/2026-tsc-meeting-minutes/meeting-minutes-october-28-2026)
- [Technical Steering Committee Meeting 2026-11-18](https://committees.docs.intersectmbo.org/intersect-technical-steering-committee/meeting-minutes/2026-tsc-meeting-minutes/meeting-minutes-november-18-2026)
- [Technical Steering Committee Meeting 2026-12-16](https://committees.docs.intersectmbo.org/intersect-technical-steering-committee/meeting-minutes/2026-tsc-meeting-minutes/meeting-minutes-december-16-2026)
- [Civics Committee Meeting 2026-10-15](https://committees.docs.intersectmbo.org/intersect-civics-committee/meeting-minutes/2026-civics-meeting-minutes/civics-minutes-15-oct-26)
- [Civics Committee Meeting 2026-12-03](https://committees.docs.intersectmbo.org/intersect-civics-committee/meeting-minutes/2026-civics-meeting-minutes/civics-minutes-03-dec-26)

## Authors

{
  "name": "Intersect",
  "witness": {
    "witnessAlgorithm": "ed25519",
    "publicKey": "05568f86955e65c1a59df5ac1985449b167c3828dccd00b3da9df36a1cf1c743",
    "signature": "98ce2e3dee7bbe6651d52b80ee14c2dd347542b10e273e01062b4d9d3040d2a4af61e5d067d375fc765745b70628cc6af53adaf6a88129b910498ea5714c9b05"
  }
}

## Onchain

{
  "deposit": "1000000000",
  "reward_account": "stake_test1uqpm2m270mxtwlykmhaszuvx7nwa0f0dtp5che4r4zq2npqtgw6vt",
  "gov_action": {
    "tag": "new_constitution",
    "constitution": {
      "anchor": {
        "url": "ipfs://bafkreiegaucyv3cvg7kleoc4aokdtq4wdosif32fqva2eg4kz4sknsjchi",
        "data_hash": "0caef103dc5996c6308e1cceb3911825d480fa552676277ef66b7481faea7cc2"
      },
      "script_hash": "e623a8691d4dbff81fac6c1c231d0482f1f20a9e6afe4d021b104977"
    }
  }
}
