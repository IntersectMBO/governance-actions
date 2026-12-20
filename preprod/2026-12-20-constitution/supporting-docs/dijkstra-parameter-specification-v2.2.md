---
title: 'Dijkstra protocol parameters: specification for the constitution update, guardrails and initial settings'

---

# Dijkstra protocol parameters: specification for the constitution update, guardrails and initial settings

**Status:** v2.2, aligned with the CAP-12 constitution amendment, draft v11
**Authors:** Carlos Lopez de Lara (IOG), Aleksandr Vershilov (Tweag)
**Date:** 2026-12-15
**Supersedes:** [dijkstra-protocol-parameters-for-constitution-update](https://docs.google.com/document/d/1M649pDQtquYr4n5QBx_Q7vfzyFINQssN8Cpp553BGvA/edit?usp=sharing) (v0.2, 2026-09-01)
**Audience:** Parameters Committee, HFWG, Civics Committee, IOG, Tweag

This document specifies every protocol parameter that the Dijkstra hard fork (PV12) introduces as updatable, in the form the ledger will accept it, with the guardrails agreed for each and the proposed initial settings. It serves three deliverables from one source:

1. the **Constitution Update and Guardrail Appendix** governance action that must name each new parameter,
2. the **guardrails script** that ships with that action, and
3. the **initial settings** carried in Dijkstra genesis or set by the first parameter update after the hard fork.

Section 5 says how to read the parameter tables. Sections 6 to 10 are descriptive: they record what the implementation and the upstream specifications define, and nothing more. Section 11 reproduces the guardrails verbatim from the CAP-12 constitution amendment, draft v11 ([CAP-12](https://cap.intersectmbo.org/#/detail/12)). Section 12 gives the initial settings. Section 13 tracks the decisions still outstanding.

---

## 1. Change log

Earlier versions (v1.0 to v1.3) are in [CHANGELOG.md](https://github.com/CarlosLopezDeLara/dijkstra-constitution-update/blob/master/CHANGELOG.md).

| Version | Date | Change |
| :---- | :---- | :---- |
| v2.2 | 2026-12-16 | **Aligned with CAP-12 draft v11.** **Section 11:** the guardrails are rebuilt from the v11 text. The fixed Endorser Block floors MEBTS-08 (zero or at least 90,112 bytes), MEBEU-M-10 (72,000,000 units) and MEBEU-S-10 (20,000,000,000 units) are removed; the floors relative to the Praos block and transaction limits stay. MEBTS-09 to MEBTS-11 are renumbered MEBTS-08 to MEBTS-10, and MEBTS-08 now also names the hardware and network bandwidth Stake Pool Operators need. MEBRS-05 also requires that Block adoption is not degraded. The hard ranges in Section 11.3 are updated to match. |
| v2.1 | 2026-12-15 | **Aligned with CAP-12 draft v10.** **Section 11:** the guardrails are rebuilt from the v10 text. Four reference-script guardrails change: MRSB-03 lowers the ceiling on `maxRefScriptSizePerBlock` to 1,572,864 bytes (1.5 times the Conway value); RSCS-03 and RSCS-04 set the `refScriptCostStride` range to 23,040 to 28,160 bytes (the Conway stride plus or minus 10%); RSCM-03 raises the ceiling on `refScriptCostMultiplier` to 1.5. The `minPoolMargin` description now states that a Parameter Update must not result in both `minPoolCost` and `minPoolMargin` being zero. The hard ranges and their rationale in Section 11.3 are updated to match. |
| v2.0 | 2026-12-07 | **Aligned with CAP-12 draft v8.** **Section 11:** the per-parameter guardrail tables are replaced by the CAP-12 v8 text, reproduced verbatim by script, with a summary of the hard ranges; no value is pending. **Section 12:** initial settings for the Leios and pool-reward parameters; reference-script settings await the Parameters Committee. **Scope (Sections 4, 8, 10):** `minPoolMargin` activates at v12 and is in CAP-12; the six Peras parameters and the two reference-input fee parameters (keys 55 and 56, new in the ledger) activate at the intra-era v13 and are outside CAP-12. **Section 9:** the ledger now rejects a `maxPledgeLeverage` below 1. **Section 2:** the guardrails are now decided in the CAP-12 text, which this document reproduces. **Section 13:** open issues updated; `minPoolMargin`, Peras and guardrail values closed. Upstream re-checked on 2026-12-07: CIP-0164 unchanged since `a2cac180`; CIPs PR #1213 still open. **Change log:** v1.0 to v1.3 moved to CHANGELOG.md, to keep the note within HackMD's 100,000-character limit. |

---

## 2. Authority: what this document follows, and what follows it

Three sources bear on each parameter, and each decides a different thing:

1. **The implementation decides the facts on chain.** cardano-ledger `master` and the Dijkstra CDDL fix each parameter's name, update key, type and governance groups. Where the implementation and a CIP disagree on any of these, this document follows the implementation, records the difference, and raises it on the CIP. CIP-0164 giving the timing parameters in seconds while the ledger carries milliseconds (open issue 2), and the Peras parameter set differing from CIP-0140's `Params` record (Section 10), are both cases of this.
2. **The upstream specifications decide what each parameter means.** CIP-0164 for the nine Leios parameters, CIP-0023 for `minPoolMargin`, CIP-0050 for `maxPledgeLeverage`, and CIP-0140 for Peras. **The four reference-script parameters have no CIP.** Their upstream is ledger [ADR-9](https://github.com/IntersectMBO/cardano-ledger/blob/master/docs/adr/2024-08-14_009-refscripts-fee-change.md) (accepted, 2024-08-14), which plays the role a CIP plays elsewhere.
3. **The CAP-12 constitution amendment decides the guardrails.** They were agreed through its public review, and Section 11 reproduces them verbatim. The initial settings in Section 12 are proposals to the Parameters Committee.

**This document follows the constitution amendment** for guardrails, and the constitution follows the implementation for names, keys, types and groups. A difference between this document and either is a defect, to be resolved rather than left standing.

Anything this document notices about a parameter's definition, semantics or symbol is raised upstream, on the CIP or with the ledger team, rather than settled here. Alternative implementations hold delivery milestones against specification conformance, so a bound that encodes a reading neither the implementation nor its upstream specification states would break that equivalence.

The parameter surface described here is fixed at the era boundary and cannot be extended afterwards without another era-to-era hard fork, because the era's `PParams` shape and CDDL are frozen when Dijkstra begins.

---

## 3. Why a constitution update before the hard fork

A parameter introduced at a hard fork holds its genesis value until the constitution names it and defines guardrails for it, introducing parameters in the Constitution ahead of the hardfork paves the way for the rollout. It is not a hard dependency, but it's desirable.

> PARAM-01 (y) Any protocol parameter that is not explicitly named in this
> document must not be changed by a "Parameter Update" action
>
> HARDFORK-05 (x) Any new updatable protocol parameters that are
> introduced with a hard fork must be included in this Appendix and
> suitable guardrails defined for those parameters
>
> NEW-CONSTITUTION-01a (x) A New Constitution or Guardrails Script
> governance action must be submitted to define any required guardrails
> for new parameters that are introduced via a Hard Fork governance action

And on naming:

> Note that, to avoid ambiguity, this Appendix uses the parameter name
> that is used in "Parameter Update" actions rather than any other
> convention.

[Dijkstra era scope](https://github.com/IntersectMBO/cardano-node/issues/6634) commits to submitting that Constitution Update ahead of the Dijkstra hard fork, once two conditions hold: the Dijkstra CDDL is ready, and the teams agree on guardrails for each new parameter. It will carry a new guardrails script.

---

## 4. Scope

**What this table covers.** Dijkstra features that introduce a new updatable protocol parameter. See [cardano-node#6634](https://github.com/IntersectMBO/cardano-node/issues/6634) for the full era scope and the activation of each feature.

| Feature | New updatable params | Activation | In CAP-12 |
| :---- | :---- | :---- | :---- |
| CIP-0164 Leios | 9 | v12 | **Yes** |
| Reference script pricing and limits | 4 (active on Conway as hardcoded values) | v12 (governable from the hard fork) | **Yes** |
| CIP-0023 Fair Min Fees | 1 (`minPoolMargin`) | v12 | **Yes** |
| CIP-0050 Pledge Leverage | 1 (`maxPledgeLeverage`) | v12 | **Yes** |
| Peras (CIP-0140) | 6 | Intra-era v13 | No: separate amendment (Section 10.1) |
| Fee function update, reference inputs | 2 | Intra-era v13 | No: separate amendment (Section 10.2) |
| Plutus V4 | Cost model entry only, no new parameter | v12 | No |

**Dijkstra introduces 23 new parameters in the code**, at parameter-update keys 34 to 56. All are in the code at v12, whether or not they do anything yet, because the era's parameter set is fixed at the era boundary.

**15 are named in CAP-12**: the 9 Leios, the 4 reference-script parameters, `minPoolMargin` and `maxPledgeLeverage`. They are active at v12 and cannot be changed until the constitution names them and defines guardrails for them. CAP-12 also amends the guardrails of the existing `minFeeRefScriptCostPerByte`, `minPoolCost` and `poolRetireMaxEpoch`.

**The other 8 activate at the intra-era v13**: the 6 Peras parameters and the 2 reference-input fee parameters. Until a later amendment names them, PARAM-01 holds them at their genesis values.

CIPs PR #1213 would add one or two more parameters if it merges (Section 6.2).

---

## 5. How to read the parameter tables

Sections 6 to 9 use the same columns.

**Two name columns.** The specification's name for the parameter, headed by whichever specification it comes from, and the ledger name. Appendix I must use the ledger name (Section 3), so that is what guardrails attach to.

**Update key.** The integer a "Parameter Update" action carries; the action holds no name at all. All 23 of Dijkstra's new parameters have keys, 34 to 56.

**Groups.** The governance groups the parameter belongs to.

**Status.** `MERGED` = on cardano-ledger `master`. `OPEN PR` = implemented but not merged. `NOT STARTED` = no implementation.

**Unit on chain.** The unit the value carries in a governance action, which is not always the unit its specification uses. Differences are called out on the row. Fractions and ratios are carried as exact rationals rather than decimals. Bounds on them are conventionally written as decimals, as the ratified text does in TC-01, "*treasuryCut* must not be lower than 0.1 (10%)".

**CDDL type (range).** The type the Dijkstra CDDL gives the parameter's entry in `protocol_param_update` (`eras/dijkstra/impl/cddl/data/dijkstra.cddl`, keys 33 to 56), with the range that type allows. The range is the outer limit on any guardrail: a value outside it cannot be encoded at all, so the ledger rejects it before the guardrails script is consulted. `uint .size 4` is 0 to 4,294,967,295 and `uint .size 2` is 0 to 65,535. `unit_interval` is 0 to 1; `nonnegative_interval` is 0 or more with no upper bound; `positive_interval` is greater than 0 with no upper bound. `ex_units` is a pair, memory first, each component 0 to 2⁶³−1. `nil` means the parameter can be unset.

Section 10 (Peras) uses the same columns with the CIP-0140 symbol in place of a spec name, plus the ledger's description of each parameter, since there is no CIP table to reproduce.

---

## 6. CIP-0164, Leios

**Source.** CIP-0164 as merged with CIP PR [CIPs#1250](https://github.com/cardano-foundation/CIPs/pull/1250) on 2026-09-15, commit `a2cac180`.

**Implementation status: `MERGED`.** All nine are on cardano-ledger `master` via PR [#6002](https://github.com/IntersectMBO/cardano-ledger/pull/6002), merged 2026-09-03. That PR implements CIP-0164 as corrected by #1250 and maps each parameter to the CIP's symbol, so the set and its semantics are the CIP's; the identifiers are the ledger's. The names in Section 6.3 are current as of the 2026-09-02 renames.

**Governance grouping.** All nine are **NetworkGroup** and **SecurityGroup**, so an update touching any of them needs SPO approval as well as DRep approval at the `dvtPPNetworkGroup` threshold. The placement comes from the ledger; CIP-0164 does not state it (open issue 1). The constitution carries its own group lists that this update has to extend, the critical-parameter list in Appendix I section 2.1 and the group lists in Appendix I section 9.

### 6.1 CIP-0164 Table 3, verbatim

A verbatim copy of Table 3 at CIPs commit `a2cac180` (PR #1250 as merged), row order included, so the two can be diffed mechanically. Cell padding is collapsed for legibility; every cell's content is the CIP's. 

<div align="center">

| Parameter | Symbol | Units | Description | Rationale |
| ---- | :----: | :----: | ---- | ---- |
| Committee size | $N_c$ | seats | Number of top-stake pools seated on the epoch's voting committee | Directly bounds votes per EB and certificate size. Governed from the stake distribution so that covered stake $\sigma(N_c)$ exceeds $\tau$ with headroom; see [feasible values](#table-7). |
| Quorum stake threshold | $\tau$ | fraction | Minimum fraction of total active stake that must be represented by votes in a certificate | Safety-critical. Must satisfy $0.5 < \tau < \sigma(N_c)$, and leave a sizable $\tau - \sigma_a$ of honest stake for the $\Delta_\text{EB}^{\text{W}}$ assumption; see [choosing the quorum threshold](#choosing-quorum-threshold). |
| <a id="l-hdr" href="#l-hdr"></a>Header diffusion period length | $L_\text{hdr}$ | seconds | Duration for RB headers to propagate network-wide | Per [equivocation detection](#equivocation-detection): must accommodate header propagation for equivocation detection. |
| <a id="l-vote" href="#l-vote"></a>Voting period length | $L_\text{vote}$ | seconds | Duration during which committee members can vote on endorser blocks | Per [voting period](#voting-period): must accommodate EB propagation and validation time. Set to minimum value that ensures honest parties can participate in voting |
| <a id="l-diff" href="#l-diff"></a>Diffusion period length | $L_\text{diff}$ | seconds | Additional period after voting to ensure network-wide EB availability | Per [diffusion period](#diffusion-period): derived from the fundamental safety constraint. Leverages the network assumption that data known to >25% of nodes propagates fully within this time |
| Maximum endorser block size | $S_\text{EB}$ | bytes | Maximum size of an endorser block itself | Limits EB size to ensure timely diffusion; prevents issues with many small transactions |
| Maximum total transaction size per endorser block | $S_\text{EB-tx}$ | bytes | Maximum total size of transactions that can be endorsed by an endorser block | Limits total transaction payload to ensure timely diffusion within stage length |
| Maximum reference script size per endorser block | $S_\text{EB-ref}$ | bytes | Maximum total size of reference scripts used by the transactions endorsed by an endorser block | The EB analogue of the Praos per-block `maxRefScriptSizePerBlock`: bounds the script bytes that must be loaded from the UTxO and evaluated per EB, which the EB's own size does not account for. |
| Maximum Plutus steps per endorser block | - | step units | Maximum computational steps allowed for Plutus scripts in a single endorser block | Limits computational resources per EB to ensure timely validation |
| Maximum Plutus memory per endorser block | - | memory units | Maximum memory allowed for Plutus scripts in a single endorser block | Limits memory resources per EB to ensure timely validation |

<em>Table 3: Protocol Parameters</em>

</div>

The note attached to Table 3 in the CIP, verbatim:

> [!NOTE]
>
> While per-transaction limits _could_ be increased based on the
> [evidence](#resource-requirements), the choice was made to deliberately **only
> introduce per-endorser-block limits** to avoid escalation of a threat:
> throughput-lowering attacks on certification would violate liveness of high
> plutus budget transactions.
>
> For example, a 26% stake attacker can trivially attack leios throughput with a
> 75% certification threshold. If an application would rely on higher (than what
> is available in praos) plutus demand transactions, those would not get
> included at all during such an attack.
>
> Despite, an application can work around this by splitting intense plutus work
> into multiple transactions and chaining them into, potentially, the same
> endorser block.

### 6.2 In-flight variant: CIPs PR #1213 would add one or two parameters to the nine

A second open PR would change the parameter set. CIP PR [#1213](https://github.com/cardano-foundation/CIPs/pull/1213) raises the Plutus resources a single transaction may use when it is carried in an endorser block. Its rows are for "Additional computational steps allowed for Plutus scripts on transactions in endorser blocks" and the matching allowance for memory, each of which "Expands the limit on computational resources per tx in an EB", and its note calls them "purely additive". The per-endorser-block budgets stay as they are; what changes is the ceiling on any one transaction inside such a block. In CIP terms that is two further rows in Table 3. In the terms this document works in, it is **two protocol parameters beyond the nine**, each needing a name, a key, guardrails and an initial value. Which of the two depends on the ledger.

Verbatim, the two rows it adds, under its own Table 3 header so they render:

| Parameter | Symbol | Units | Description | Rationale |
| ---- | :----: | :----: | ---- | ---- |
| Maximum _additional_ Plutus steps per tx in endorser block | - | step units | Additional computational steps allowed for Plutus scripts on transactions in endorser blocks | Expands the limit on computational resources per tx in an EB |
| Maximum _additional_ Plutus memory per tx in endorser block | - | memory units | Maximum memory allowed for Plutus scripts in a single endorser block | Expands the limit on memory resources per tx in an EB |


**Consequence for this specification.** If #1213 gets merged for PV12, the constitution update must name and bound an additional per-transaction Plutus budget for EBs. Whether that is one parameter or two depends on the ledger.

**Where this stands.** The ledger implements the nine, in #1250's shape. #1213 is still open, last updated on 2026-07-30, and is not part of v12. CAP-12 does not name its parameters.

### 6.3 The nine parameters

Columns as set out in Section 5. Naming convention on the ledger side, per PR #6002: the `leios` prefix marks the parameters governing the protocol's rounds and its voting committee, and the size limits are named after what they bound, in the manner of the existing `maxTxSize` and `maxRefScriptSizePerBlock`. That is why the CIP's "Maximum endorser block size" is `maxEndorserBlockReferencesSize` on chain: what it bounds is the list of transaction references.

Ten CIP rows map to nine ledger parameters: the Plutus step and memory budgets are one value at key 47, the same shape as the existing `maxBlockExecutionUnits`.

| CIP-0164 name | Symbol | Ledger name | Update key | Unit on chain | CDDL type (range) | Groups | Status |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| Committee size | $N_c$ | `leiosCommitteeSize` | 43 | seats | `uint .size 2` (0 to 65,535) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Quorum stake threshold | $\tau$ | `leiosQuorumStakeThreshold` | 44 | fraction of total active stake | `unit_interval` (0 to 1) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Header diffusion period length | $L_\text{hdr}$ | `leiosAnnouncementPeriodLength` | 40 | **milliseconds** | `uint .size 4` (0 to 4,294,967,295) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Voting period length | $L_\text{vote}$ | `leiosVotePeriodLength` | 41 | **milliseconds** | `uint .size 4` (0 to 4,294,967,295) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Diffusion period length | $L_\text{diff}$ | `leiosDiffusionPeriodLength` | 42 | **milliseconds** | `uint .size 4` (0 to 4,294,967,295) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Maximum endorser block size | $S_\text{EB}$ | `maxEndorserBlockReferencesSize` | 45 | bytes | `uint .size 4` (0 to 4,294,967,295) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Maximum total transaction size per endorser block | $S_\text{EB-tx}$ | `maxEndorserBlockTxsSize` | 46 | bytes | `uint .size 4` (0 to 4,294,967,295) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Maximum reference script size per endorser block | $S_\text{EB-ref}$ | `maxRefScriptSizePerEndorserBlock` | 48 | bytes | `uint .size 4` (0 to 4,294,967,295) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Maximum Plutus memory per endorser block | none | `maxEndorserBlockExecutionUnits[memory]` | 47 | memory units | `ex_units`, memory component (0 to 2⁶³−1) | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| Maximum Plutus steps per endorser block | none | `maxEndorserBlockExecutionUnits[steps]` | 47 | step units | `ex_units`, steps component (0 to 2⁶³−1) | **NetworkGroup**, **SecurityGroup** | `MERGED` |

The `[memory]` and `[steps]` notation follows the constitution's treatment of `maxBlockExecutionUnits`, guardrailed separately per index. On chain the two are one value at key 47, a pair ordered **memory first** (`ex_units = [mem, steps]`); these two rows are the only place this table departs from Table 3's order. An update to that key carries both components.

**Units.** CIP-0164 gives the three timing parameters in seconds; The implementation uses milliseconds, so 1 s, 4 s and 7 s are 1000 ms, 4,000ms and 7,000ms. **This document writes every timing value in milliseconds.** Aligning the CIP's Units column is open issue 2.

### 6.4 Relations: the constraints these parameters must jointly satisfy

Leios security constrains the timing parameters jointly, against each other and against network characteristics that are measured rather than governed. Tables 1 and 2 are those characteristics, verbatim.

**Line links point at CIPs commit `a2cac180` (PR #1250 as merged), not at `master`.** 

<div align="center">

| Characteristic | Symbol | Description | Observed Range by Simulations |
| ---- | :----: | ---- | :----: |
| <a id="delta-hdr" href="#delta-hdr"></a>Header propagation | $\Delta_\text{hdr}$ | Time for constant size headers (< 1,500 bytes) to propagate network-wide | < 1 second |
| <a id="delta-rb" href="#delta-rb"></a>RB diffusion | $\Delta_\text{RB}$ | Complete ranking block propagation and adoption time | < 5 seconds |
| <a id="delta-eb-H" href="#delta-eb-H"></a>EB optimistic diffusion | $\Delta_\text{EB}^{\text{O}}$ | EB **diffusion** time (transmission + processing) under favorable network conditions | 1-3 seconds |
| <a id="delta-eb-A" href="#delta-eb-A"></a>EB worst-case transmission | $\Delta_\text{EB}^{\text{W}}$ | EB **transmission** time for certified EBs starting from >25% network coverage (processing already completed during voting) | 15-20 seconds |

<em>Table 1: Network Characteristics</em>

</div>

<div align="center">

| Characteristic | Symbol | Description | Observed Range by Simulations |
| ---- | :----: | ---- | :----: |
| <a id="delta-reapply" href="#delta-reapply"></a>EB reapplication | $\Delta_\text{reapply}$ | Certified EB reapplication with minimal checks and UTxO updates | < 1 second |
| <a id="delta-applytxs" href="#delta-applytxs"></a>Transaction validation | $\Delta_\text{applyTxs}$ | Standard Praos transaction validation time for RB processing | ~1 second |

<em>Table 2: Ledger Characteristics</em>

</div>

The constraints specified in the CIP must be taken into account when setting initial values for the Leios parameters and their guardrails:

**R1. Equivocation detection window.** [L576-L582](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L576-L582). Voting starts $3 \times L_\text{hdr}$ after an RB announces an EB, one $L_\text{hdr}$ for each step of the CIP's Detection Mechanism list: "Initial header propagation", "Conflicting header propagation" and "Equivocation evidence propagation". Honest nodes then refuse to vote for any EB from an RB slot where equivocation was detected ([L589-L592](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L589-L592)), and EB diffusion continues during this window ([L597](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L597)).

**R2. Voting period.** [L614-L616](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L614-L616). Verbatim: "The voting period must accommodate EB diffusion (transmission and processing):"

$$3 \times L_\text{hdr} + L_\text{vote} > \Delta_\text{EB}^{\text{O}}$$

**R3. Diffusion period.** [L641-L643](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L641-L643). Verbatim: "The diffusion period must satisfy:"

$$L_\text{diff} \geq \Delta_\text{EB}^{\text{W}} + \Delta_\text{reapply} - \Delta_\text{RB} - 3 \times L_\text{hdr} - L_\text{vote}$$

**R4. EB reapplication constraint.** [L689-L691](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L689-L691). Verbatim: "Reapplying a certified EB cannot cost more than standard transaction processing."

$$\Delta_\text{reapply} < \Delta_\text{applyTxs}$$

**R5. Certified EB transmission constraint.** [L697-L700](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L697-L700). Verbatim: "Any certified EB referenced by an RB must be transmitted (but not necessarily be processed) before that RB needs to be processed."

$$\Delta_\text{EB}^{\text{W}} < 3 \times L_\text{hdr} + L_\text{vote} + L_\text{diff} + (\Delta_\text{RB} - \Delta_\text{applyTxs})$$

**R6. Quorum threshold** [L504](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L504) and [L2568-L2577](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L2568-L2577). From below, $\tau$ must exceed the adversarial stake Praos tolerates by a sizable margin, because $\tau - \sigma_a$ is the honest stake provably holding every certified EB when voting ends, and that remainder is the coverage $\Delta_\text{EB}^{\text{W}}$ is measured from. Verbatim: "Below $\tau = 0.5$ the bound fails outright, since two disjoint sets of voters could each reach a quorum and certify conflicting EBs; a threshold in the 50s clears that only nominally and leaves nothing for the assumption above." From above:

$$0.5 < \tau < \sigma(N_c)$$

where $\sigma(N_c)$ is the cumulative active stake of the top $N_c$ pools, read off the prevailing stake distribution. $\sigma(N_c) - \tau$ is the abstention budget: the seated stake that can decline to vote before no quorum can form.

**R7. Certificate inclusion delay in slots.** [L408-L423](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L408-L423). The total delay $3 \times L_\text{hdr} + L_\text{vote} + L_\text{diff}$ is a wall-clock duration, and chain inclusion needs a whole number of slots, so it is divided by `slotLength` and **rounded up**. At mainnet's `slotLength` of one second the division is exact for the CIP's feasible values.

**R8. Committee size against the stake distribution.** [L2634-L2640](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L2634-L2640). $\sigma(N_c)$ must exceed $\tau$ or the abstention budget is negative and no quorum can form. Verbatim: "This is a hard floor rather than an operating point: at exactly $\tau$ every seated pool must vote and be reachable within $L_\text{vote}$, so a practical choice leaves budget for pools that are offline, [keyless](#key-registration), or slow."

**R9. Individual transaction size is unchanged.** [L661-L666](https://github.com/cardano-foundation/CIPs/blob/a2cac18039d7bab6c0dc1a806ad8a96b8b0546fc/CIP-0164/README.md?plain=1#L661-L666). Verbatim: "Note that $S_\text{EB-tx}$ does not change the maximum size of individual transactions. The existing `maxTxSize` parameter remains unchanged and continues to limit individual transaction sizes."

---

## 7. Ledger ADR-9, Reference script pricing and limits

### 7.1 Origin: why the values exist, and why they become parameters now

Source throughout: ledger [ADR-9](https://github.com/IntersectMBO/cardano-ledger/blob/master/docs/adr/2024-08-14_009-refscripts-fee-change.md), accepted 2024-08-14.

**The problem.** Deserialising a script carries an overhead large enough that a script can be made expensive to deserialise and cheap to execute. Used as a reference script, that was an attack vector, and ADR-9 records it as exacerbated by there being no limit on reference-script bytes per transaction beyond the transaction size itself. The result was a DDoS route: many transactions costing the attacker very little and expensive for a node to validate. The underlying gap, per ADR-9, is that reference-script overhead "was not properly accounted for when this feature was introduced in the Babbage era".

**The first attempt, and why it fell short.** Conway introduced `minFeeRefScriptCostPerByte`, a flat rate per reference-script byte. ADR-9 records that it was deliberately set to a moderate value rather than a deterrent one, because a rate high enough to stop the attack would have made reference scripts nearly as expensive as regular scripts, with the intention of tuning it later.

**What forced the current design.** The attack was carried out on mainnet on 25 June 2024. A flat rate cannot be both cheap for ordinary use and a deterrent at scale, so ADR-9 replaced it with a curve, verbatim: "Instead of using the same linear cost for the whole size we split this total size into `25KiB` chunks and each subsequent chunk will get a linear pricing cost that is higher than the previous one by a multiplier of `1.2`. In other words pricing for the first `25KiB` will be as with the initial approach, just the value of `minFeeRefScriptCostPerByte`. The following `25KiB` will have the price of `minFeeRefScriptCostPerByte * multiplier` and so on." Price grows exponentially while size grows linearly, so the common case stays cheap, which ADR-9 puts at up to 25 KiB per transaction, and climbs steeply above it: the last 25 KiB before the per-transaction cap is priced at 3.6 times the base rate. The chunk count restarts for each transaction. Two hard caps bound the total, 200 KiB per transaction and 1 MiB per block.

**Why the values were hardcoded, and why that ends now.** Adding protocol parameters was out of reach that late in the Conway release cycle, so the four values were compiled in, with the intent stated in ADR-9 verbatim: they "will be turned into proper protocol parameters in the next era". Dijkstra is that era, and that is the whole of the change. The same four values are stated in Dijkstra genesis and become updatable by governance, with the fee curve and the caps behaving exactly as they do today.

### 7.2 The four parameters

**Governance grouping.** All four are **NetworkGroup** and **SecurityGroup**, so SPO-voted.

| ADR-9 name | Ledger name | Update key | CDDL type (range) | Conway hardcoded value | What it bounds | Groups | Status |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| "Limit per block" | `maxRefScriptSizePerBlock` | 34 | `uint .size 4` (0 to 4,294,967,295) | 1,048,576 bytes (1 MiB) | Total bytes of all reference scripts used by all transactions in a block | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| "Limit per transaction" | `maxRefScriptSizePerTx` | 35 | `uint .size 4` (0 to 4,294,967,295) | 204,800 bytes (200 KiB) | Total bytes of reference scripts a single transaction may use | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| "Size increment" (`sizeIncrement`) | `refScriptCostStride` | 36 | `positive_word32` (1 to 4,294,967,295) | 25,600 bytes (25 KiB) | Size increment within which the per-byte price stays constant before the next escalation step | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| "Multiplier" (`multiplier`) | `refScriptCostMultiplier` | 37 | `positive_interval` (greater than 0) | 1.2 | Growth factor applied to the per-byte price at each stride boundary | **NetworkGroup**, **SecurityGroup** | `MERGED` |

ADR-9 names these four descriptively rather than as identifiers, so the first column quotes its labels, with `sizeIncrement` and `multiplier` being the names its code snippet uses. The values come from the same place, verbatim: "Limit per transaction: `200KiB` (or `204800` bytes)", "Limit per block: `1MiB` (or `1048576` bytes)", "Size increment: `25KiB` (or 25,600 bytes)" and "Multiplier: `1.2`". Zero is rejected by the encoding for the stride and the multiplier, before any guardrail is consulted.

**`minFeeRefScriptCostPerByte` is already governed.** A Conway parameter, key 33, **EconomicGroup** and **SecurityGroup**, carrying MFRS-01 (must not exceed 1,000) and MFRS-02 (must not be negative). **The ratified constitution spells it `minFeeRefScriptCoinsPerByte`, in all seven places it appears, and the parameter-update name is `minFeeRefScriptCostPerByte`.** By the constitution's own rule in Section 3 the parameter-update name governs, so CAP-12 corrects the spelling in all seven places. Because their text changes, MFRS-01 to MFRS-04 become MFRS-01a to MFRS-04a; MFRS-01a also states its unit. CAP-12 rewrites the description as the base (tier-1) rate of the tiered fee and adds MFRS-05 to MFRS-09 (Section 11.4).

---

## 8. CIP-0023, Min Pool Margin `minPoolMargin`

| CIP-0023 name | Ledger name | Update key | Unit on chain | CDDL type (range) | Groups | Status |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| `minPoolMargin` (identical) | `minPoolMargin` | 39 | fraction | `unit_interval` (0 to 1) | **EconomicGroup** | `MERGED` |

**Definition** (CIP-0023, verbatim): "`minPoolMargin` defines the lower bound for the pool margin (variable fee), i.e., the minimum allowable percentage of rewards a pool can take. Pool registration and update certificates MUST have `margin >= minPoolMargin`." Bounding the `margin` field of `pool_params`, itself a `unit_interval`, fixes the parameter's domain at 0 to 1 without CIP-0023 having to state it. It complements `minPoolCost`, the fixed-fee floor, already governed by MPC-01 and MPC-02. CAP-12 replaces MPC-03 with MPC-03a, which sets `minPoolCost` in conjunction with `minPoolMargin`, and adds MPM-04, a joint floor on the two (Section 11.4).

**Mechanics.** The backward-compatible route CIP-0023 itself recommends is the one being taken, rather than the MUST-reject rule. Verbatim from CIP-0023: "if a pool's margin is less than `minPoolMargin`, the protocol-level `minPoolMargin` overrides the pool's registered `margin` during reward calculation. This minimizes disruption and lets legacy pool certificates remain valid". Pool registrations and updates with a lower margin are therefore not rejected, and existing certificates stay valid. The same clamping is planned for the pool `cost` field against `minPoolCost`.

**Status.** Implemented: the reward-calculation logic closed ledger issue [#5954](https://github.com/IntersectMBO/cardano-ledger/issues/5954), and cardano-node#6634 lists CIP-0023 as activating at v12. CAP-12 therefore names it, with guardrails MPM-01 to MPM-06. The proposed initial setting is 0 (Section 12.2).

---

## 9. CIP-0050, Pledge Leverage `maxPledgeLeverage`

| CIP-0050 name | Ledger name | Update key | Unit on chain | CDDL type (range) | Groups | Status |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| "Maximum pledge leverage", $L$ | `maxPledgeLeverage` | 38 | ratio | `max_pledge_leverage`: `nonnegative_interval` (0 or more) or `nil` | **TechnicalGroup** | `MERGED` |

**The only nullable parameter in CAP-12.** `perasBootstrapRound` (Section 10.1) is also nullable but outside CAP-12. The value may be a non-negative ratio or `null`, and `null` is how it is introduced at the hard fork, which is equivalent to how every era before Dijkstra behaves. No ratified parameter is nullable, so CAP-12 adds PARAM-07, which requires each nullable parameter's guardrails to say whether governance may set it to null.

**Definition.** A cap on pool leverage, the ratio of a pool's total stake to its pledge, applied inside the rewards calculation.

**Mechanics.** Eligible stake in the rewards formula becomes the minimum of the pool's stake, the saturation point z0 = 1/k, and L times its pledge. Stake above L times pledge earns nothing, for the operator or its delegators. With the parameter set, a zero-pledge pool earns zero rewards on delegated stake. Pools whose pledge supports their stake are unaffected and keep the a0 boost.

**Range** (CIP-0050, verbatim): "**Range of *L*:** 1 ≤ *L* ≤ 10,000 (dimensionless ratio). An *L* of 10,000 represents an extremely high allowed leverage (i.e. pledge need only be 0.01% of the stake), effectively similar to the status quo with a very weak pledge influence. An *L* of 1 represents a very strict requirement where a pool's stake cannot exceed its pledge (100% pledge) if it is to earn full rewards." Its simulations swept L over {10, 100, 1000, 10,000} and concluded, verbatim: "The sweet spot lies at the lower end of the tested range (~10 to ~100), where Sybil protection is strongest yet the number of viable pools remains healthy."

**Status.** Merged, with the reward-calculation semantics active. Since ledger commit `d85f58814c` (2026-11-21) the ledger rejects an update that sets it below 1, matching the CIP's range and MPL-01 to MPL-03. Introduced unset, so per ledger PR #5943 "for the feature to really become active the first real value must be set via a governance action". The constitution entry is therefore a precondition for the feature doing anything at all.

---

## 10. Parameters activating at v13, outside CAP-12

These eight parameters are in the code at v12 and activate at the intra-era v13. CAP-12 does not name them; a later amendment will. Until then PARAM-01 holds them at their genesis values.

### 10.1 Peras

**Outside CAP-12.** CAP-12 removed the Peras parameters in its v4 draft, following the Parameters Committee's recommendation of 2026-10-15: the v12 changes are more urgent, Peras merits its own forum, and interactions with Leios may only surface after integration. The rest of this section records the implemented parameters for that later amendment.

**Source.** [CIP-0140](https://github.com/cardano-foundation/CIPs/tree/master/CIP-0140). Its `Params` record defines seven protocol parameters: $U$ round length, $L$ block-selection offset, $A$ certificate expiration, $R$ chain-ignorance period, $K$ cool-down period, $B$ certification boost and $\tau$ quorum. Committee size $n$ appears only in its feasible-values table. Some of those parameters are dependent and some are not governable, so the implemented set differs from the CIP's (see below). The CIP update to match the implemented set is a work in progress.

**Implementation status: `MERGED`.** All six are on cardano-ledger `master` via PR [#6067](https://github.com/IntersectMBO/cardano-ledger/pull/6067), merged 2026-09-28, which closed ledger issue [#5966](https://github.com/IntersectMBO/cardano-ledger/issues/5966). Names, update keys, types and groups below are the ledger's: `eras/dijkstra/impl/src/Cardano/Ledger/Dijkstra/PParams.hs` and `eras/dijkstra/impl/cddl/data/dijkstra.cddl`, keys 49 to 54. The descriptions are the ledger's doc comments. Other sources that track the set: the [Peras decision log](https://github.com/tweag/cardano-peras/blob/main/doc/adr/0003-protocol-parameters.md), which discusses each parameter and whether it should be governable, and [cardano-peras#283](https://github.com/tweag/cardano-peras/issues/283).

**Governance grouping.** All six are **NetworkGroup** and **SecurityGroup**, so an update touching any of them needs SPO approval as well as DRep approval at the `dvtPPNetworkGroup` threshold, the same as the nine Leios parameters. The placement comes from the ledger; CIP-0140 does not state it (open issue 1). Earlier versions of this document expected TechnicalGroup for the DRep threshold.

| CIP-0140 symbol | Ledger name | Update key | Unit on chain | CDDL type (range) | Description (ledger) | Groups | Status |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| $L$ | `perasMinCandidateBlockAge` | 49 | slots | `slot_interval` = `uint .size 4` (0 to 4,294,967,295) | Minimum age for a block to be eligible for voting in a Peras round. | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| $h$ | `perasHealingFactor` | 50 | ratio | `positive_interval` (greater than 0) | Healing time coefficient used to derive the length of a cooldown period. | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| $B$ | `perasCertBoost` | 51 | chain weight | `uint .size 2` (0 to 65,535) | Extra chain weight that a Peras Certificate gives to a boosted block. | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| $n$ | `perasTargetCommitteeSize` | 52 | members | `uint .size 2` (0 to 65,535) | Target size of the voting committee. | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| $R_\text{bootstrap}$ | `perasBootstrapRound` | 53 | round number | `nil` or `uint .size 4` (0 to 4,294,967,295) | Round number used to manually bootstrap voting at a specific time. | **NetworkGroup**, **SecurityGroup** | `MERGED` |
| $\tau_\mathsf{margin}$ | `perasQuorumThresholdSafetyMargin` | 54 | fraction | `unit_interval` (0 to 1) | Extra safety margin added on top of the 75% quorum threshold baseline. Must be between 0 and 0.25, inclusive. | **NetworkGroup**, **SecurityGroup** | `MERGED` |

The names are the parameter-update names. `peras…L` in the ledger source is the Haskell accessor, not the name a "Parameter Update" action uses (Section 3).

Initial values proposed by the Peras team, to be set in Dijkstra genesis. The ledger defines no defaults, and the values take effect only once Peras activates at v13:

| Ledger name | Proposed initial value |
| :---- | ----: |
| `perasMinCandidateBlockAge` | 30 slots |
| `perasHealingFactor` | 2 |
| `perasCertBoost` | 15 |
| `perasTargetCommitteeSize` | 900 |
| `perasBootstrapRound` | unset (`nil`) |
| `perasQuorumThresholdSafetyMargin` | 0.1 |

> [!NOTE]
>
> Committee size $n$ is a governed quantity in CIP-0140's feasible-values table but not a field of its `Params` record. There are some discussions how to track committee size and a committee selection algorithm with few various approaches, that affect the certificate size. $n$ parameter is required only in one of those, but so far Peras team believes that including this parameter is the cleanest and safest approach, no matter what decision will take an effect. The ledger now carries it as `perasTargetCommitteeSize`.

Other parameters that are mentioned in CIP could not be included as they are either non-changeable without implementation modifications or have only one reasonable value. In particular the quorum threshold $\tau$ is not a parameter: the ledger fixes it at a 75% baseline, and `perasQuorumThresholdSafetyMargin` is added on top of it.

`perasBootstrapRound` was not considered in CIP-140 because CIP did not cover the Peras enablement. The Peras voting rules are defined in a way that if there were no Peras votes on the chain Peras could not start voting. There are two ways how to bootstrap Peras, either to modify voting rules and introduce special cases that would lead to additional research, or introduce a special parameter that would allow to unblock Peras. Peras team decided that such parameter is better solution because it largely simplify codebases (incl. alternative nodes), rules and introduces a way to unblock Peras in case of an unforeseen situation. It is nullable, like `maxPledgeLeverage` (Section 9), and is unset when introduced.

`perasQuorumThresholdSafetyMargin` is required to mitigate potential security due to possible transfer of the votes to the malicious nodes. The ledger's doc comment bounds it to 0 to 0.25 inclusive, but no ledger rule enforces that bound; only the `unit_interval` type (0 to 1) is enforced. A guardrail in the later amendment will therefore be the only enforcement of the 0.25 limit.

> [!NOTE]
>
> As per CIP-140, when Peras will be enabled we will have to change security parameter $k$ to keep the same safety properties. However in this update we do not propose to change those as Peras is not planned to be enabled in the Hard Fork.

### 10.2 Reference-input fees

**Outside CAP-12.** Part of the fee function update, which ships at v12 and activates at the intra-era v13 (cardano-node#6634). Added to the ledger in commit `6d57bb507f` (2026-09-24); the multi-asset parameter was renamed in `09d00711fc` (2026-11-06). Names, keys, types and groups are the ledger's; the descriptions are its doc comments.

| Ledger name | Update key | Unit on chain | CDDL type (range) | Description (ledger) | Groups | Status |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| `refInputsCostPerMultiAssetByte` | 55 | lovelace per byte | `coin` (0 to 2⁶⁴−1) | Fee charged per byte of binary overhead of the multi-assets present in the values of a transaction's reference inputs. Extracting large amounts of data from disk is a bottleneck once ledger state is stored on disk, so this acts as a monetary deterrent against it. | **EconomicGroup**, **SecurityGroup** | `MERGED` |
| `refInputsCostPerDatumByte` | 56 | lovelace per byte | `coin` (0 to 2⁶⁴−1) | Fee charged per byte of datum attached to a transaction's reference inputs. Same rationale as `refInputsCostPerMultiAssetByte`. | **EconomicGroup**, **SecurityGroup** | `MERGED` |

---

## 11. Guardrails

**Agreed.** The guardrails are those of the CAP-12 constitution amendment, draft v11. This section reproduces them verbatim from that text, generated by script so the two cannot drift; the [CAP-12 text](https://cap.intersectmbo.org/#/detail/12) is authoritative. The Guardrails Script enforces the (y) guardrails; the Constitutional Committee assesses the others.

### 11.1 How the ratified constitution expresses a guardrail

Each guardrail carries a symbol saying whether the Guardrails Script can enforce it. The three, verbatim from Appendix I:

> Symbol and Explanation
>
> -   (y) The Guardrail Script can be used to enforce the Guardrail
>
> -   (x) The Guardrail Script cannot be used to enforce the Guardrail
>
> -   (~ - reason) The Guardrail Script cannot be used to enforce the
>     Guardrail for the reason given, but future ledger changes could
>     enable this.

For further details on how the guardrails operate and how to set them, refer to the on-chain ratified Constitution at https://bafkreieyuknozbtewyurfqoagvplvykadn6a4u6wglupavdz46bbsnnl6e.ipfs.inbrowser.link/

### 11.2 Guardrail identifier naming

The ratified Appendix I uses a parameter initialism plus a sequence number (MBBS for `maxBlockBodySize`, MPC for `minPoolCost`, PPI for `poolPledgeInfluence`), with an extra letter for indexed parameters (MBEU-S, MBEU-M). A ratified guardrail whose text changes takes a new label with a letter suffix (MPC-03 becomes MPC-03a), and its old label is retired. The new prefixes:

| Ledger name | Prefix |
| :---- | :---- |
| Joint Leios timing relations | LLS |
| `leiosAnnouncementPeriodLength` | LAPL |
| `leiosVotePeriodLength` | LVPL |
| `leiosDiffusionPeriodLength` | LDPL |
| `leiosCommitteeSize` | LCS |
| `leiosQuorumStakeThreshold` | LQST |
| `maxEndorserBlockReferencesSize` | MEBRS |
| `maxEndorserBlockTxsSize` | MEBTS |
| `maxEndorserBlockExecutionUnits[memory]` | MEBEU-M |
| `maxEndorserBlockExecutionUnits[steps]` | MEBEU-S |
| `maxRefScriptSizePerEndorserBlock` | MRSEB |
| `maxRefScriptSizePerBlock` | MRSB |
| `maxRefScriptSizePerTx` | MRST |
| `refScriptCostStride` | RSCS |
| `refScriptCostMultiplier` | RSCM |
| `minPoolMargin` | MPM |
| `maxPledgeLeverage` | MPL |

### 11.3 Hard ranges at a glance

The inclusive ranges the guardrails allow, with the reason for each endpoint. The guardrail text in Section 11.4 is authoritative; joint constraints also apply.

| Parameter and guardrails | Hard range (inclusive) | Rationale |
| ---- | ---- | ---- |
| `minPoolMargin` · MPM-01/02/04 | 0% to 50% | Zero permits initialization and reliance on fixed fees. The ceiling limits the margin governance may impose on all pools. |
| `maxPledgeLeverage` · MPL-01/02/03 | Null or 1× to 10,000× | CIP-0050 ranges from one unit of eligible stake per unit pledged to a loose cap. Null disables the cap. |
| `maxEndorserBlockReferencesSize` · MEBRS-02/03 | 15,000 bytes to 600,000 bytes | The floor fits references for roughly a Praos block of small transactions. The ceiling bounds propagation work above the proposed 40,000-byte launch setting. |
| `maxEndorserBlockTxsSize` · MEBTS-02/03/04/10 | Zero, or at least `maxBlockBodySize` and `maxTxSize` up to 12,000,000 bytes | The positive floor is relative: at least the current block-body and transaction limits, which preserves Praos capacity. The design ceiling permits staged growth. Zero enables temporary deactivation. |
| `maxRefScriptSizePerEndorserBlock` · MRSEB-03/04/05/09 | 1,048,576 bytes to 30,000,000 bytes | The floor preserves the Conway block allowance and must cover the prevailing block and transaction limits. The ceiling accommodates modeled M2 demand. |
| `maxEndorserBlockExecutionUnits[memory]` · MEBEU-M-02/03/04/08 | At least the current block and transaction memory budgets, and not zero, up to 7,000,000,000 units | The relative floor preserves the Praos block budget. The ceiling covers the modeled M2 workload of 5.4 billion units. |
| `maxEndorserBlockExecutionUnits[steps]` · MEBEU-S-02/03/04/08 | At least the current block and transaction step budgets, and not zero, up to 2,000,000,000,000 steps | The relative floor preserves the Praos step budget. CIP-0164 Table 7 supports the ceiling, above the 1.5 trillion steps modeled for M2. |
| `leiosAnnouncementPeriodLength` · LAPL-01/02 | 500 ms to 2,000 ms | The floor allows header propagation. Each extra millisecond uses three milliseconds of the joint budget. Measured propagation still needs headroom. |
| `leiosVotePeriodLength` · LVPL-01/02 | 2,000 ms to 6,000 ms | The floor allows validation and vote return. The ceiling leaves two seconds above the proposed launch setting while reserving time for diffusion. |
| `leiosDiffusionPeriodLength` · LDPL-01/02 | 4,000 ms to 10,000 ms | The floor allows delivery before a Ranking Block references the certificate. The ceiling leaves three seconds above the proposed launch setting. |
| `leiosCommitteeSize` · LCS-03/04/07/09 | 250 seats to 2,000 seats | The floor excludes very small committees. The ceiling permits growth as delegation shifts while bounding vote traffic. |
| `leiosQuorumStakeThreshold` · LQST-03/04 | 68% of active stake to 90% of active stake | The rounded Praos calculation informs the floor. The ceiling leaves room for missed votes. Both bounds are script-checkable. |
| `maxRefScriptSizePerTx` · MRST-03/04 | 204,800 bytes to 307,200 bytes | The floor preserves Conway capacity for applications. The ceiling allows 50% growth while bounding work per transaction. MRST-08 prohibits decreases. |
| `maxRefScriptSizePerBlock` · MRSB-03/04 | 409,600 bytes to 1,572,864 bytes | The floor allows an incident response below Conway while fitting the largest permitted transaction. The ceiling allows 1.5 times the Conway block limit. |
| `refScriptCostStride` · RSCS-03/04 | 23,040 bytes to 28,160 bytes | The Conway stride of 25,600 bytes plus or minus 10%. A Parameter Update can move the stride, and with it the point at which each tier begins, by up to 10% in either direction. |
| `refScriptCostMultiplier` · RSCM-02/03 | 1.2× to 1.5× | The floor preserves Conway’s 20% tier premium. The ceiling allows a premium of up to 50% per tier, raising the fee on larger transactions. |

### 11.4 Guardrails, verbatim from CAP-12 v11

For each new parameter, the whole constitution section is reproduced: its description and its guardrails. For existing parameters and general rules, only the guardrails CAP-12 adds or changes are shown; the rest stand as ratified.

#### General rules (Appendix I, section 2)

PARAM-07 (y) Notwithstanding PARAM-02a, where the ledger allows a protocol parameter to be set to null (unset), its guardrails must state whether a "Parameter Update" action may set it to null. If they don't, the Guardrails Script must reject the action. Guardrails that bound the parameter's value apply only when a value is set. Setting a parameter to null, or from null to a value, counts as a change for all notice and frequency guardrails, except for a reversion under Reverting Changes (section 1).

PARAM-08 (x) A Parameter Update that lowers *minFeeRefScriptCostPerByte* or *refScriptCostMultiplier*, increases *refScriptCostStride*, or increases *maxRefScriptSizePerTx*, *maxRefScriptSizePerBlock*, or *maxRefScriptSizePerEndorserBlock* must demonstrate that the resulting settings preserve reference-script denial-of-service protection.

The proposal must evaluate all related changes together. It must demonstrate that nodes can process the reference-script workloads permitted by the proposed settings within the applicable protocol deadlines, with sufficient margin for variation in node performance and network conditions. It must also explain why the fees charged for those workloads remain an adequate deterrent to denial of service.

#### Existing parameters: new and changed guardrails

**`minPoolCost`** (economic)

MPC-03a (x - "should") *minPoolCost* should be set in conjunction with *minPoolMargin*, considering the economic cost of operating a pool.

**Network parameters, general** (Appendix I, section 2.3)

NETWORK-02a (x - "should") Only one network parameter should be changed per epoch unless they are directly correlated, e.g., per-transaction and per-block memory unit limits. The Leios parameters are directly correlated with each other, and with the Praos limits that set their floors, and may be changed together in one epoch when detailed benchmarking/simulation confirm the combined change.

NETWORK-03 (x - "unquantifiable") A "Parameter Update" action that increases *maxEndorserBlockReferencesSize*, *maxEndorserBlockTxsSize*, *maxRefScriptSizePerEndorserBlock* or *maxEndorserBlockExecutionUnits* (*memory* or *steps*) must include or reference benchmark results when it is submitted on-chain. The benchmarks must evaluate the Endorser Block configuration that would result from the action, including any concurrent changes to related parameters in that action. One benchmark may support multiple increases in the same action if it demonstrates compliance with the applicable Guardrails for each increase. Simulation may supplement the benchmarks.

**`poolRetireMaxEpoch`** (technical/security)

PRME-02a (y) *poolRetireMaxEpoch* must not be lower than 1

##### Reference script fee per byte (minFeeRefScriptCostPerByte)

The base (tier-1) fee, in lovelace per byte, for using Plutus reference scripts in a transaction.

It is never zero, since a zero base rate makes the whole reference-script tiered fee zero and removes its denial-of-service protection.

**Guardrails**

MFRS-01a (y) *minFeeRefScriptCostPerByte* must not exceed 1,000 lovelace per byte (0.001 ada per byte)

- This ensures that transactions can be paid for

MFRS-02a (y) *minFeeRefScriptCostPerByte* must not be negative

MFRS-03a (x - "should") To maintain a consistent level of protection against denial-of-service attacks, *minFeeRefScriptCostPerByte* should be adjusted whenever Plutus Execution prices are adjusted (*executionUnitPrices[steps/memory]*) and whenever *txFeeFixed* is adjusted

MFRS-04a (x - "unquantifiable") Any changes to *minFeeRefScriptCostPerByte* must consider the implications of reducing the cost of a denial-of-service attack or increasing the maximum transaction fee

MFRS-05 (y) *minFeeRefScriptCostPerByte* must not be zero

MFRS-06 (x) *minFeeRefScriptCostPerByte* × *maxRefScriptSizePerBlock* must not be lower than the per-block denial-of-service cost established by detailed benchmarking/simulation

MFRS-07 (x) *minFeeRefScriptCostPerByte* × *maxRefScriptSizePerEndorserBlock* must not be lower than the per-Endorser-Block denial-of-service cost established by detailed benchmarking/simulation

MFRS-08 (y) *minFeeRefScriptCostPerByte* must not be lower than 15 lovelace per byte

MFRS-09 (~ - no access to existing parameter values) *minFeeRefScriptCostPerByte* must not exceed *txFeePerByte*

#### Economic parameters

##### Minimum Pool Margin (minPoolMargin)

Part of the rewards mechanism. Defines the lower bound for the pool margin (variable fee), that is, the minimum allowable percentage of rewards a pool can take. Introduced by CIP-0023, it complements *minPoolCost*, the fixed-fee floor. It is a fraction between 0 and 1.

Pool registration and update certificates with a lower margin remain valid: if a pool's registered margin is less than *minPoolMargin*, then *minPoolMargin* overrides the pool's registered margin during the reward calculation. The parameter is introduced with the Dijkstra hard fork at a value of 0. Governance may subsequently set or restore a zero margin when *minPoolCost* is at least 170 ada.

At a zero minimum margin, the minimum pool cost must be at least 170 ada. At a zero minimum pool cost, the minimum margin must be at least 4%. A Parameter Update must not result in both *minPoolCost* and *minPoolMargin* being zero. MPM-04 sets the minimum for intermediate combinations.

**Guardrails**

MPM-01 (y) *minPoolMargin* must not be negative

MPM-02 (y) *minPoolMargin* must not exceed 0.5 (50%)

MPM-03 (x - "should") *minPoolMargin* should be set in conjunction with *minPoolCost*, considering both delegator rewards and the economic viability of operating a pool

MPM-04 (~ - no access to existing parameter values) A Parameter Update that changes *minPoolCost*, *minPoolMargin*, or both must leave the resulting values satisfying the following constraint, with *minPoolCost* expressed in ada and *minPoolMargin* expressed as a fraction between 0 and 1:

(*minPoolCost* / 170) + (*minPoolMargin* / 0.04) ≥ 1

MPM-05 (x - "should") An increase to *minPoolMargin* should be announced at least 18 epochs (approximately 3 months) in advance, together with an analysis of the effect on pool and delegator rewards

MPM-06 (~ - no access to change history) *minPoolMargin* must not be changed more than once in any 36-epoch period (approximately 6 months)

#### Leios parameters

##### Maximum Endorser Block Size (maxEndorserBlockReferencesSize)

The maximum size, in bytes, of an Endorser Block itself: the list of transaction references it carries, not the transactions those references point to. It limits Endorser Block size to ensure timely diffusion, and prevents issues with many small transactions. CIP-0164 calls this the maximum endorser block size; the parameter is named after what it bounds, the list of transaction references.

**Guardrails**

MEBRS-01 (y) *maxEndorserBlockReferencesSize* must not be negative

MEBRS-02 (y) *maxEndorserBlockReferencesSize* must not be lower than 15,000 bytes

MEBRS-03 (y) *maxEndorserBlockReferencesSize* must not exceed 600,000 bytes

MEBRS-04 (x - "should") *maxEndorserBlockReferencesSize* should be large enough to reference transactions filling *maxEndorserBlockTxsSize*, given the expected transaction sizes

MEBRS-05 (x - "unquantifiable") Any increase to *maxEndorserBlockReferencesSize* must be confirmed by detailed benchmarking/simulation showing that LLS-01 continues to hold and Block adoption is not degraded

MEBRS-06 (x - "should") *maxEndorserBlockReferencesSize* should be changed by at most 120,000 bytes per epoch (5 days)

MEBRS-07 (y) *maxEndorserBlockReferencesSize* must not be zero

MEBRS-08 (x - exceptional circumstances) *maxEndorserBlockReferencesSize* must not be decreased, other than in exceptional circumstances where there are potential problems with security, performance, functionality or long-term sustainability

##### Maximum Total Transaction Size per Endorser Block (maxEndorserBlockTxsSize)

The maximum total size, in bytes, of the transactions that can be endorsed by a single Endorser Block. It limits the total transaction payload so that an Endorser Block and its transactions can diffuse and be validated before voting on it closes. It does not change the maximum size of individual transactions: *maxTxSize* remains unchanged and continues to limit individual transaction sizes.

Setting this parameter to zero temporarily deactivates Leios upon enactment, as provided in MEBTS-10. A positive setting is never lower than *maxTxSize*, so that any valid transaction can be endorsed by an Endorser Block.

**Guardrails**

MEBTS-01 (y) *maxEndorserBlockTxsSize* must not be negative

MEBTS-02 (~ - no access to existing parameter values) When *maxEndorserBlockTxsSize* is positive, it must be at least *maxBlockBodySize*

MEBTS-03 (y) *maxEndorserBlockTxsSize* must not exceed 12,000,000 bytes

MEBTS-04 (~ - no access to existing parameter values) When *maxEndorserBlockTxsSize* is positive, it must not be lower than *maxTxSize*

MEBTS-05 (x - "unquantifiable") A change that sets *maxEndorserBlockTxsSize* to a positive value must be confirmed by detailed benchmarking/simulation demonstrating that, with an Endorser Block using all the transaction bytes this limit allows, LLS-01 and LLS-02 continue to hold

MEBTS-06 (x - "should") Between positive settings, *maxEndorserBlockTxsSize* should be changed by at most 1,000,000 bytes per epoch (5 days)

MEBTS-07 (x - exceptional circumstances) *maxEndorserBlockTxsSize* must not be decreased, other than in exceptional circumstances where there are potential problems with security, performance, functionality or long-term sustainability

MEBTS-08 (x - "should") A proposal to increase *maxEndorserBlockTxsSize* from a positive setting should explain why the additional capacity is warranted, considering observed utilisation, expected demand and the cost to Stake Pool Operators, including any increase in the hardware or network bandwidth they need. A proposal to restore a value above the last positive setting before deactivation should provide the same explanation for the additional capacity.

MEBTS-09 (x) A governance action to increase *maxEndorserBlockTxsSize* must be supported by a published benchmark showing that Endorser Blocks at the proposed setting are validated within the voting window and certified at the expected rate. The benchmark report must describe the ledger state, workload and network conditions used and explain how they represent the mainnet conditions relevant to validation and certification.

MEBTS-10 (x) *maxEndorserBlockTxsSize* may be set to zero only to deactivate Leios temporarily in response to an issue attributable to Leios that puts the liveness, security or normal operation of Cardano at risk. The deactivation proposal must identify who assessed the incident and explain the evidence for attributing the issue to Leios and concluding that it puts Cardano at risk. Once that risk is resolved, a Parameter Update restoring a positive value must be submitted without undue delay. The restoration proposal must explain the basis for concluding that the risk has been resolved. The proposed restoration value should be no more than 1,000,000 bytes above the last positive value before deactivation.

##### Endorser Block Reference Script Size (maxRefScriptSizePerEndorserBlock)

The maximum total size, in bytes, of reference scripts used by the transactions endorsed by a single Endorser Block. It is the Endorser Block analogue of *maxRefScriptSizePerBlock*: it bounds the script bytes that must be loaded from the UTxO and evaluated per Endorser Block, which the Endorser Block's own size does not account for.

It is never lower than *maxRefScriptSizePerTx*, so that any valid transaction can be included in an Endorser Block.

**Guardrails**

MRSEB-01 (y) *maxRefScriptSizePerEndorserBlock* must not be negative

MRSEB-02 (y) *maxRefScriptSizePerEndorserBlock* must not be zero

MRSEB-03 (y) *maxRefScriptSizePerEndorserBlock* must not exceed 30,000,000 bytes

MRSEB-04 (~ - no access to existing parameter values) *maxRefScriptSizePerEndorserBlock* must not be lower than *maxRefScriptSizePerBlock*

MRSEB-05 (~ - no access to existing parameter values) *maxRefScriptSizePerEndorserBlock* must not be lower than *maxRefScriptSizePerTx*

MRSEB-06 (x - "unquantifiable") Any increase to *maxRefScriptSizePerEndorserBlock* must be confirmed by detailed benchmarking/simulation demonstrating that, with an Endorser Block using all the reference-script bytes this limit allows, LLS-01 continues to hold

MRSEB-07 (x - "should") *maxRefScriptSizePerEndorserBlock* should be changed by at most 8,000,000 bytes per epoch (5 days)

MRSEB-08 (x - exceptional circumstances) *maxRefScriptSizePerEndorserBlock* must not be decreased, other than in exceptional circumstances where there are potential problems with security, performance, functionality or long-term sustainability

MRSEB-09 (y) *maxRefScriptSizePerEndorserBlock* must not be lower than 1,048,576 bytes

##### Endorser Block Memory Unit Limits (maxEndorserBlockExecutionUnits[memory])

The maximum memory allowed for Plutus scripts in a single Endorser Block. It limits memory resources per Endorser Block to ensure timely validation. It is a per-Endorser-Block limit, distinct from the per-block limit (*maxBlockExecutionUnits[memory]*) and the per-transaction limit (*maxTxExecutionUnits[memory]*), which are unchanged. The memory and steps limits are carried together as a single parameter, so an update to either carries both.

It is never lower than *maxTxExecutionUnits[memory]*, so that any valid transaction can be endorsed by an Endorser Block. It is set together with *maxEndorserBlockExecutionUnits[steps]*, so that an Endorser Block using both limits in full still satisfies LLS-01.

**Guardrails**

MEBEU-M-01 (y) *maxEndorserBlockExecutionUnits[memory]* must not be negative

MEBEU-M-02 (~ - no access to existing parameter values) *maxEndorserBlockExecutionUnits[memory]* must be at least *maxBlockExecutionUnits[memory]*

MEBEU-M-03 (y) *maxEndorserBlockExecutionUnits[memory]* must not exceed 7,000,000,000 units

MEBEU-M-04 (~ - no access to existing parameter values) *maxEndorserBlockExecutionUnits[memory]* must not be lower than *maxTxExecutionUnits[memory]*

MEBEU-M-05 (x - "unquantifiable") Any change to *maxEndorserBlockExecutionUnits[memory]* must be confirmed by detailed benchmarking/simulation demonstrating that, with an Endorser Block using all the memory this limit allows, LLS-01 and LLS-02 continue to hold

MEBEU-M-06 (x - "should") *maxEndorserBlockExecutionUnits[memory]* should be set together with *maxEndorserBlockExecutionUnits[steps]*

MEBEU-M-07 (x - "should") *maxEndorserBlockExecutionUnits[memory]* should be changed by at most 1,800,000,000 units per epoch (5 days)

MEBEU-M-08 (y) *maxEndorserBlockExecutionUnits[memory]* must not be zero

MEBEU-M-09 (x - exceptional circumstances) *maxEndorserBlockExecutionUnits[memory]* must not be decreased, other than in exceptional circumstances where there are potential problems with security, performance, functionality or long-term sustainability

##### Endorser Block CPU Unit Limits (maxEndorserBlockExecutionUnits[steps])

The maximum computational steps allowed for Plutus scripts in a single Endorser Block. It limits computational resources per Endorser Block to ensure timely validation. It is a per-Endorser-Block limit, distinct from the per-block limit (*maxBlockExecutionUnits[steps]*) and the per-transaction limit (*maxTxExecutionUnits[steps]*), which are unchanged.

It is never lower than *maxTxExecutionUnits[steps]*, so that any valid transaction can be endorsed by an Endorser Block. It is set together with *maxEndorserBlockExecutionUnits[memory]*, so that an Endorser Block using both limits in full still satisfies LLS-01.

**Guardrails**

MEBEU-S-01 (y) *maxEndorserBlockExecutionUnits[steps]* must not be negative

MEBEU-S-02 (~ - no access to existing parameter values) *maxEndorserBlockExecutionUnits[steps]* must be at least *maxBlockExecutionUnits[steps]*

MEBEU-S-03 (y) *maxEndorserBlockExecutionUnits[steps]* must not exceed 2,000,000,000,000 units

MEBEU-S-04 (~ - no access to existing parameter values) *maxEndorserBlockExecutionUnits[steps]* must not be lower than *maxTxExecutionUnits[steps]*

MEBEU-S-05 (x - "unquantifiable") Any change to *maxEndorserBlockExecutionUnits[steps]* must be confirmed by detailed benchmarking/simulation demonstrating that, with an Endorser Block using all the steps this limit allows, LLS-01 and LLS-02 continue to hold

MEBEU-S-06 (x - "should") *maxEndorserBlockExecutionUnits[steps]* should be set together with *maxEndorserBlockExecutionUnits[memory]*

MEBEU-S-07 (x - "should") *maxEndorserBlockExecutionUnits[steps]* should be changed by at most 450,000,000,000 units per epoch (5 days)

MEBEU-S-08 (y) *maxEndorserBlockExecutionUnits[steps]* must not be zero

MEBEU-S-09 (x - exceptional circumstances) *maxEndorserBlockExecutionUnits[steps]* must not be decreased, other than in exceptional circumstances where there are potential problems with security, performance, functionality or long-term sustainability

##### Leios Timing Parameters

The three Leios timing parameters below, the header diffusion period length (L_hdr, *leiosAnnouncementPeriodLength*), the voting period length (L_vote, *leiosVotePeriodLength*) and the diffusion period length (L_diff, *leiosDiffusionPeriodLength*), are expressed in milliseconds. Voting on an Endorser Block starts 3 × L_hdr after the Block announcing it and lasts L_vote. A Leios Certificate for that Endorser Block can be included in a Block no earlier than 3 × L_hdr + L_vote + L_diff after it was announced; that total is converted to a whole number of slots by dividing it by the slot length and rounding up.

The parameters are tightly coupled through the guardrails below, so a change to any one of them must be evaluated against the values of the other two. They may nevertheless be changed individually or together: the guardrails are conditions on the values that result from a change, not a requirement to change all three.

The joint guardrails ensure that Leios Committee members can receive and validate an Endorser Block before voting on it ends, and that every honest node receives a certified Endorser Block in time to process a Block that includes its certificate within the Block diffusion time. Larger Endorser Blocks take longer to diffuse, so changes to the Endorser Block limits are checked against these guardrails too.

They also keep the total, in slots, below the expected number of slots between Blocks. Intervals between Blocks are random, so the longer this total, the larger the share of Blocks produced before a certificate can be included.

The guardrails refer to the following measured characteristics of the network and the ledger. They are not protocol parameters: each is established by detailed benchmarking/simulation, and may change as the network evolves.

- *Endorser Block diffusion time*: the time for an Endorser Block to be transmitted and validated network-wide under favourable network conditions, as defined through testnet validation

- *certified Endorser Block transmission time*: the worst-case time for a certified Endorser Block to reach all honest nodes, starting from the stake that voted for it

- *Block diffusion time*: the time for a Block to propagate and be adopted network-wide

- *transaction validation time*: the standard Praos transaction validation time for Ranking Block processing

**Guardrails**

LLS-01 (x) 3 × *leiosAnnouncementPeriodLength* + *leiosVotePeriodLength* must exceed the Endorser Block diffusion time. This must continue to hold after any change to the timing parameters or to *maxEndorserBlockReferencesSize*, *maxEndorserBlockTxsSize*, *maxEndorserBlockExecutionUnits* or *maxRefScriptSizePerEndorserBlock*

LLS-02 (x) 3 × *leiosAnnouncementPeriodLength* + *leiosVotePeriodLength* + *leiosDiffusionPeriodLength* + (Block diffusion time − transaction validation time) must exceed the certified Endorser Block transmission time

LLS-03 (~ - no access to existing parameter values) 3 × *leiosAnnouncementPeriodLength* + *leiosVotePeriodLength* + *leiosDiffusionPeriodLength*, converted to a whole number of slots by dividing it by the slot length and rounding up, must be lower than 1 divided by the active slot coefficient, the expected number of slots between Blocks. At the current active slot coefficient of 0.05 and slot length of one second, the total must not exceed 19 seconds. This joint limit applies in addition to the individual ceilings in LAPL-02, LVPL-02 and LDPL-02.

##### Leios Header Diffusion Period Length (leiosAnnouncementPeriodLength)

The duration, in milliseconds, for Block headers to propagate network-wide (L_hdr). It must accommodate header propagation for equivocation detection: voting starts three header diffusion periods after a Block announces an Endorser Block, one for each of initial header propagation, conflicting header propagation and equivocation evidence propagation.

**Guardrails**

LAPL-01 (y) *leiosAnnouncementPeriodLength* must not be lower than 500 milliseconds

LAPL-02 (y) *leiosAnnouncementPeriodLength* must not exceed 2,000 milliseconds

LAPL-03 (y) *leiosAnnouncementPeriodLength* must not be negative

LAPL-04 (x) *leiosAnnouncementPeriodLength* must exceed the time it takes a Block header to propagate network-wide, with headroom for adverse network conditions, as measured by detailed benchmarking/simulation

LAPL-05 (x) Any change to *leiosAnnouncementPeriodLength* must be evaluated together with the values of *leiosVotePeriodLength* and *leiosDiffusionPeriodLength* that will apply alongside it, and validated via simulation against LLS-01 to LLS-03. The three parameters may be changed individually or together

LAPL-06 (y) *leiosAnnouncementPeriodLength* must not be zero

##### Leios Voting Period Length (leiosVotePeriodLength)

The duration, in milliseconds, during which Leios Committee members can vote on Endorser Blocks (L_vote). It must accommodate Endorser Block propagation and validation time, and is set to the minimum value that ensures honest parties can participate in voting.

**Guardrails**

LVPL-01 (y) *leiosVotePeriodLength* must not be lower than 2,000 milliseconds

LVPL-02 (y) *leiosVotePeriodLength* must not exceed 6,000 milliseconds

LVPL-03 (y) *leiosVotePeriodLength* must not be negative

LVPL-04 (x) *leiosVotePeriodLength* must be long enough for Leios Committee members to receive and validate an Endorser Block and for their votes to diffuse to Block producers, as shown by detailed benchmarking/simulation

LVPL-05 (x) Any change to *leiosVotePeriodLength* must be evaluated together with the values of *leiosAnnouncementPeriodLength* and *leiosDiffusionPeriodLength* that will apply alongside it, and validated via simulation against LLS-01 to LLS-03. The three parameters may be changed individually or together

LVPL-06 (y) *leiosVotePeriodLength* must not be zero

##### Leios Diffusion Period Length (leiosDiffusionPeriodLength)

The additional duration, in milliseconds, after voting that ensures network-wide availability of a certified Endorser Block (L_diff). It is derived from the fundamental safety constraint, and relies on the network assumption that data known to more than 25% of nodes propagates fully within this time.

**Guardrails**

LDPL-01 (y) *leiosDiffusionPeriodLength* must not be lower than 4,000 milliseconds

LDPL-02 (y) *leiosDiffusionPeriodLength* must not exceed 10,000 milliseconds

LDPL-03 (y) *leiosDiffusionPeriodLength* must not be negative

LDPL-04 (x) *leiosDiffusionPeriodLength* must be long enough for a certified Endorser Block to reach all honest nodes before a Block that includes its certificate needs to be processed, as shown by detailed benchmarking/simulation

LDPL-05 (x) Any change to *leiosDiffusionPeriodLength* must be evaluated together with the values of *leiosAnnouncementPeriodLength* and *leiosVotePeriodLength* that will apply alongside it, and validated via simulation against LLS-01 to LLS-03. The three parameters may be changed individually or together

LDPL-06 (y) *leiosDiffusionPeriodLength* must not be zero

##### Leios Committee Size (leiosCommitteeSize)

The number of top-stake Stake Pools seated on each epoch's Leios Committee (N_c). The value is a whole number of seats (e.g., 900), not a stake fraction. It directly bounds the number of votes per Endorser Block and the size of a Leios Certificate.

When committee size or quorum is set, the seated Stake Pools must cover a share of total active stake at least 10 percentage points above quorum under the prevailing stake distribution. This margin allows for seated Stake Pools that are offline, have no registered voting key, or vote too late.

**Guardrails**

LCS-01 (y) *leiosCommitteeSize* must not be negative

LCS-02 (y) *leiosCommitteeSize* must not be zero

LCS-03 (y) *leiosCommitteeSize* must not be lower than 250 (seats)

LCS-04 (x) When *leiosCommitteeSize* or *leiosQuorumStakeThreshold* is set, the share of total active stake held by the seated Stake Pools under the prevailing stake distribution must be at least 10 percentage points above *leiosQuorumStakeThreshold*.

LCS-05 (x - "unquantifiable") The impact of any increase to *leiosCommitteeSize* must be confirmed by detailed benchmarking/simulation, to show that the resulting vote traffic per Endorser Block still diffuses within *leiosVotePeriodLength*

LCS-06 (x) Any change to *leiosCommitteeSize* must be supported by an analysis of the prevailing stake distribution showing that LCS-04 continues to hold

LCS-07 (x) *leiosCommitteeSize* and *leiosQuorumStakeThreshold* must be evaluated jointly. A proposal to change either parameter must include an analysis showing that the resulting settings meet LCS-04 under the prevailing stake distribution.

LCS-08 (x - "should") *leiosCommitteeSize* should be reviewed whenever *stakePoolTargetNum*, *maxPledgeLeverage* or the stake distribution change materially

LCS-09 (y) *leiosCommitteeSize* must not exceed 2,000 (seats)

##### Leios Quorum Stake Threshold (leiosQuorumStakeThreshold)

The minimum fraction of total active stake that must be represented by votes in a Leios Certificate (τ). The permitted range is 0.68 to 0.9 inclusive, expressed as a fraction of total active stake (e.g., 0.75 represents 75% of total active stake).

It is safety-critical. It must be lower than the stake coverage of the seated Leios Committee. It must also exceed the adversarial stake that the protocol tolerates by a sizable margin, because the honest stake above that margin is what guarantees that a certified Endorser Block is held widely enough to reach all honest nodes by the end of the diffusion period.

**Guardrails**

LQST-03 (y) *leiosQuorumStakeThreshold* must not be lower than 0.68 (68%)

LQST-04 (y) *leiosQuorumStakeThreshold* must not exceed 0.9 (90%)

LQST-05 (x) *leiosQuorumStakeThreshold* must be strictly lower than the share of active stake held by the Stake Pools seated under *leiosCommitteeSize*, under the prevailing stake distribution

LQST-06 (x) Any decrease to *leiosQuorumStakeThreshold* must be accompanied by a security analysis demonstrating that the honest stake guaranteed to hold a certified Endorser Block, *leiosQuorumStakeThreshold* minus the adversarial stake the protocol tolerates, remains large enough for LLS-02 to hold

LQST-07 (x) *leiosQuorumStakeThreshold* and *leiosCommitteeSize* must be evaluated jointly; any change to either must be accompanied by a combined security analysis demonstrating that the joint settings satisfy the Leios protocol safety and liveness requirements

LQST-08 (x - "unquantifiable") Any change to *leiosQuorumStakeThreshold* must be confirmed by detailed benchmarking/simulation

LQST-09 (x - "should") *leiosQuorumStakeThreshold* should not normally be changed more than once in any 18-epoch period (approximately 3 months).

#### Reference-script parameters

##### Reference Script Protection Parameters

The following four parameters govern the reference-script denial-of-service protections that were introduced as a security update during the Conway era. In the Conway ledger their values are fixed constants that no governance action can change. From the Dijkstra hard fork they become updatable protocol parameters, and the guardrails below constrain how governance may set them. They operate alongside *minFeeRefScriptCostPerByte* (defined above), which sets the base per-byte price to which the tiered reference-script fee is applied.

##### Maximum Reference Script Size Per Transaction (maxRefScriptSizePerTx)

The maximum total size, in bytes, of all reference scripts a single transaction may use. Each reference is counted separately, even when the same script is referenced more than once. A transaction whose combined reference-script size exceeds this limit is invalid. In the Conway ledger this value is fixed at 204,800 bytes; from the Dijkstra hard fork it becomes governable. It works together with the reference-script tiered fee (see *minFeeRefScriptCostPerByte*, *refScriptCostStride*, and *refScriptCostMultiplier*) and with the per-block limit (*maxRefScriptSizePerBlock*). The ledger represents it as an unsigned 32-bit integer (0 to 4,294,967,295 bytes).

A transaction is never permitted more reference-script data than an entire Block or Endorser Block, so that any valid transaction can be included in either. The limit is never decreased, so that funds locked by scripts that must be supplied as reference scripts remain spendable. Increases are reviewed together with the reference-script tiered fee parameters, so that denial-of-service protection is preserved.

**Guardrails**

MRST-01 (y) *maxRefScriptSizePerTx* must not be negative

MRST-02 (y) *maxRefScriptSizePerTx* must not be zero

MRST-03 (y) *maxRefScriptSizePerTx* must not exceed 307,200 bytes

MRST-04 (y) *maxRefScriptSizePerTx* must not be lower than 204,800 bytes

MRST-05 (~ - no access to existing parameter values) *maxRefScriptSizePerTx* must not exceed *maxRefScriptSizePerBlock*

MRST-06 (x - "should") Any increase to *maxRefScriptSizePerTx* should be reviewed together with the reference-script tiered fee parameters (*minFeeRefScriptCostPerByte*, *refScriptCostStride*, *refScriptCostMultiplier*)

MRST-07 (~ - no access to existing parameter values) *maxRefScriptSizePerTx* must not exceed *maxRefScriptSizePerEndorserBlock*

MRST-08 (~ - no access to existing parameter values) *maxRefScriptSizePerTx* must not be decreased

MRST-09 (x - "unquantifiable") Any increase to *maxRefScriptSizePerTx* must be confirmed by detailed benchmarking/simulation demonstrating that the validation cost of a transaction using the maximum permitted reference-script size remains within the processing constraints of nodes

MRST-10 (x - "should") *maxRefScriptSizePerTx* should not be increased by more than 25,600 bytes in any epoch

MRST-11 (~ - no access to existing parameter values) *maxRefScriptSizePerTx* must not be lower than *maxTxSize*

##### Maximum Reference Script Size Per Block (maxRefScriptSizePerBlock)

The maximum total size, in bytes, of all reference scripts referenced by all transactions in a single block, counted with multiplicity. A block whose combined reference-script size exceeds this limit is invalid. This parameter bounds the reference-script validation work that a single block can impose on nodes. In the Conway ledger this value is fixed at 1,048,576 bytes; from the Dijkstra hard fork it becomes governable. The ledger represents it as an unsigned 32-bit integer (0 to 4,294,967,295 bytes).

It is never lower than *maxRefScriptSizePerTx*, so that any valid transaction can be included in a Block.

**Guardrails**

MRSB-01 (y) *maxRefScriptSizePerBlock* must not be negative

MRSB-02 (y) *maxRefScriptSizePerBlock* must not be zero

MRSB-03 (y) *maxRefScriptSizePerBlock* must not exceed 1,572,864 bytes

MRSB-04 (y) *maxRefScriptSizePerBlock* must not be lower than 409,600 bytes

MRSB-05 (~ - no access to existing parameter values) *maxRefScriptSizePerBlock* must not be lower than *maxRefScriptSizePerTx*

MRSB-06 (x - "unquantifiable") Any increase to *maxRefScriptSizePerBlock* must be confirmed by detailed benchmarking/simulation demonstrating that the reference-script validation cost of a maximally-filled Block remains within the processing constraints of nodes

MRSB-07 (x - "should") *maxRefScriptSizePerBlock* should be changed by at most 262,144 bytes per epoch (5 days)

MRSB-08 (x - exceptional circumstances) *maxRefScriptSizePerBlock* must not be decreased, other than in exceptional circumstances where there are potential problems with security, performance, functionality or long-term sustainability

##### Reference Script Cost Stride (refScriptCostStride)

The increment size, in bytes, over which the per-byte price of reference scripts grows. Reference-script fees follow a tiered, stepwise-exponential schedule: the first *refScriptCostStride* bytes of a transaction's reference scripts are priced at the base rate (*minFeeRefScriptCostPerByte*), and each subsequent stride of *refScriptCostStride* bytes is priced at the previous tier's rate multiplied by *refScriptCostMultiplier*. A smaller stride makes fees escalate more steeply with reference-script size; a larger stride approaches a flat per-byte fee. In the Conway ledger this value is fixed at 25,600 bytes; from the Dijkstra hard fork it becomes governable. The ledger represents it as a non-zero unsigned 32-bit integer (1 to 4,294,967,295 bytes); a stride of zero is rejected by the ledger encoding before any guardrail is consulted.

The stride is kept lower than *maxRefScriptSizePerTx*, so that transactions using large reference scripts reach the higher pricing steps of the fee curve. It is set together with *refScriptCostMultiplier* and *minFeeRefScriptCostPerByte*, so that the reference-script tiered fee continues to make large reference-script transactions progressively more expensive, preserving denial-of-service protection.

**Guardrails**

RSCS-01 (y) *refScriptCostStride* must not be zero

RSCS-02 (y) *refScriptCostStride* must not be negative

RSCS-03 (y) *refScriptCostStride* must not exceed 28,160 bytes

RSCS-04 (y) *refScriptCostStride* must not be lower than 23,040 bytes

RSCS-05 (~ - no access to existing parameter values) *refScriptCostStride* must be lower than *maxRefScriptSizePerTx*

RSCS-06 (x - "should") *refScriptCostStride* should be set together with *refScriptCostMultiplier* and *minFeeRefScriptCostPerByte*

RSCS-07 (x - "unquantifiable") Any change to *refScriptCostStride* must be confirmed by detailed benchmarking/simulation demonstrating that the reference-script denial-of-service protection is preserved. A proposed decrease to *refScriptCostStride* must also quantify the effect on reference-script fees for existing mainnet workloads and for a transaction using the maximum permitted reference-script size.

##### Reference Script Cost Multiplier (refScriptCostMultiplier)

The growth factor applied to the per-byte reference-script price at each successive stride (*refScriptCostStride*). Strides are numbered starting at 1. Each byte in stride *k* is charged at the base rate (*minFeeRefScriptCostPerByte*) multiplied by *refScriptCostMultiplier* raised to the power (*k* − 1). The first stride has exponent 0, so every byte in it is charged at the base rate. The second stride has exponent 1, so every byte in it is charged at the base rate multiplied by *refScriptCostMultiplier*. A value of 1.0 yields a flat per-byte fee; values above 1.0 make each additional stride of reference-script data progressively more expensive. In the Conway ledger this value is fixed at 1.2; from the Dijkstra hard fork it becomes governable. The ledger represents it as a positive rational number (strictly greater than zero); a multiplier of zero is rejected by the ledger encoding before any guardrail is consulted.

The 1.2 floor makes each successive tier at least 20% more expensive per byte, preserving the Conway price increase between tiers. It is set together with *refScriptCostStride* and *minFeeRefScriptCostPerByte*, to preserve the intended denial-of-service protection of the reference-script tiered fee.

**Guardrails**

RSCM-01 (y) *refScriptCostMultiplier* must not be negative

RSCM-02 (y) *refScriptCostMultiplier* must not be lower than 1.2

RSCM-03 (y) *refScriptCostMultiplier* must not exceed 1.5

RSCM-04 (x - "should") *refScriptCostMultiplier* should be set together with *refScriptCostStride* and *minFeeRefScriptCostPerByte*

RSCM-05 (x - "unquantifiable") Any change to *refScriptCostMultiplier* must be confirmed by detailed benchmarking/simulation demonstrating that the reference-script denial-of-service protection is preserved

RSCM-06 (y) *refScriptCostMultiplier* must not be zero

#### Technical/security parameters

##### Maximum Pledge Leverage (maxPledgeLeverage)

Part of the rewards mechanism; provides protection against Sybil attack. Caps a pool's reward-eligible stake at the lower of the saturation point (1 / *stakePoolTargetNum*) and *maxPledgeLeverage* times the pool's pledge, so a pool reaches full rewards only when its pledge is proportionate to its stake. Stake above *maxPledgeLeverage* times the pool's pledge earns no rewards, for the operator or its delegators. Introduced by CIP-0050.

It may be unset (null). It is introduced unset at the Dijkstra hard fork, which leaves the rewards calculation as it was in earlier eras, and the cap takes effect only once a "Parameter Update" action sets a value. When set, it is a ratio between 1 and 10,000, the range given in CIP-0050. A "Parameter Update" action may also return it to unset, which removes the cap again. Notice should be given before it is first set, lowered or unset, so that pool operators and delegators can rebalance before rewards are affected.

**Guardrails**

MPL-01 (y) *maxPledgeLeverage*, when set, must not be lower than 1

MPL-02 (y) *maxPledgeLeverage*, when set, must not exceed 10,000

MPL-03 (y) *maxPledgeLeverage* may be set to null (unset); the Guardrails Script must accept a null value, and MPL-01 and MPL-02 apply only when a value is set

MPL-04 (x - "should") *maxPledgeLeverage* should be set in conjunction with *stakePoolTargetNum* and the prevailing *poolPledgeInfluence*

MPL-05 (x - "should") A change that first sets, lowers or unsets *maxPledgeLeverage* should be announced at least 18 epochs (approximately 3 months) in advance, together with an analysis of the delegated stake that would lose reward eligibility. Where the change proposes a leverage value, the analysis should also compare the total stake that could earn rewards under that value with the amount of ada that could be staked, taking into account each pool's pledge and saturation limit.

MPL-06 (~ - no access to change history) *maxPledgeLeverage* must not be changed, including set to or from null, more than once in any 36-epoch period (approximately 6 months)

MPL-07 (y) *maxPledgeLeverage*, when set, must not be negative

### 11.5 Terms the guardrails rely on

CAP-12 adds three definitions to Appendix I's terminology and extends the Block and Protocol Parameters definitions, verbatim. It also extends the Benchmarking and Reverting Changes definitions; see the CAP-12 text.

Block. A container of data produced by a Stake Pool that includes, at minimum, a header. Block production and block forging are used interchangeably. Under the Leios protocol, a Block is also referred to as a Ranking Block (RB), to distinguish it from an Endorser Block. Blocks form the chain exactly as before; under the Leios protocol a Block may additionally announce an Endorser Block and may include a Leios Certificate for a previously announced one. Unless expressly stated otherwise, the term Block refers to a Ranking Block and not to an Endorser Block.

Endorser Block (EB). Under the Leios protocol, a supplementary block, produced by the same Stake Pool that produced the Ranking Block announcing it, which carries references to additional transactions (rather than the transactions themselves) in order to increase transaction throughput beyond what a Ranking Block can include directly. An Endorser Block is validated and voted on by the Leios Committee; its referenced transactions become part of the Cardano Blockchain only if it gathers sufficient votes to be certified and the resulting Leios Certificate is included in a subsequent Ranking Block. An Endorser Block that is not certified in time is discarded, and its transactions remain eligible for inclusion in later blocks.

Leios Committee. The set of Stake Pools eligible to vote on Endorser Blocks during an epoch: the Stake Pools with the most active stake, up to the number set by *leiosCommitteeSize*, determined once per epoch.

Leios Certificate. An aggregated cryptographic proof, composed of Leios Committee votes, that attests that votes representing at least *leiosQuorumStakeThreshold* of total active stake were cast for the same Endorser Block.

Protocol Parameters. Protocol settings that define how the Cardano Blockchain functions; modifiable through applicable governance processes. Some protocol parameters may be unset (null), meaning they have no value; what that means for a parameter is given in its description.

The measured terms used by LLS-01 to LLS-03 (Endorser Block diffusion time, certified Endorser Block transmission time, Block diffusion time, transaction validation time) are defined in the Leios Timing Parameters section above.

---

## 12. Initial settings

The values each new parameter takes at the Dijkstra hard fork, set in the Dijkstra genesis file (ratified HARDFORK-06). Each must lie within the guardrails of Section 11.

### 12.1 Leios

IO's proposal to the Parameters Committee. Timing and resource figures were measured on Leios release-candidate builds; IO will run the full set on the hard-fork node before the genesis file is fixed.

| Ledger name | Proposed initial setting | Praos equivalent today | Basis |
| :---- | :---- | :---- | :---- |
| `maxEndorserBlockTxsSize` | 260,000 bytes | 90,112 bytes per block (`maxBlockBodySize`) | The networking team's conservative size before the egress scheduler. About twice Praos transaction-byte capacity |
| `maxEndorserBlockReferencesSize` | 40,000 bytes | New in Leios | Caps an EB at about 1,111 transactions |
| `maxEndorserBlockExecutionUnits[memory]` | 390,000,000 memory units | 72,000,000 per block | A full 260,000-byte EB of script-dense transactions |
| `maxEndorserBlockExecutionUnits[steps]` | 153,000,000,000 steps | 20,000,000,000 per block | As for memory |
| `maxRefScriptSizePerEndorserBlock` | 4,000,000 bytes | 1,048,576 bytes per block | Covers the densest mainnet block scaled to a full EB. Benchmark pending |
| `leiosAnnouncementPeriodLength` | 1,000 ms | New in Leios | CIP-0164's bound for headers to cross the network |
| `leiosVotePeriodLength` | 4,000 ms | New in Leios | CIP-0164: 7 s from announcement to receive and validate an EB |
| `leiosDiffusionPeriodLength` | 7,000 ms | New in Leios | CIP-0164: meets its diffusion condition with margin |
| `leiosCommitteeSize` | 600 seats | New in Leios | Covers about 95% of active stake, 20 points above the quorum |
| `leiosQuorumStakeThreshold` | 0.75 of total active stake | New in Leios | CIP-0164 |

The timing values give 3 × 1,000 + 4,000 + 7,000 = 14,000 ms, within the 19-second joint limit of LLS-03. Per-transaction limits stay as they are today.

### 12.2 Stake pool rewards

| Ledger name | Initial setting | Effect |
| :---- | :---- | :---- |
| `minPoolMargin` | 0 | No margin floor: pool rewards are calculated as today |
| `maxPledgeLeverage` | Unset (null) | No leverage cap: the existing pledge calculation stays in effect until governance sets a value |

### 12.3 Reference-script parameters

**Awaiting the Parameters Committee's recommendation.** The table gives the values fixed in the Conway ledger for comparison.

| Ledger name | Conway value | Initial setting |
| :---- | :---- | :---- |
| `maxRefScriptSizePerTx` | 204,800 bytes (200 KiB) | Awaiting recommendation |
| `maxRefScriptSizePerBlock` | 1,048,576 bytes (1 MiB) | Awaiting recommendation |
| `refScriptCostStride` | 25,600 bytes (25 KiB) | Awaiting recommendation |
| `refScriptCostMultiplier` | 1.2 | Awaiting recommendation |
| `minFeeRefScriptCostPerByte` (existing, already governable) | 15 lovelace per byte | Unchanged unless governance changes it |

---

## 13. Open issues

**1. No specification states the governance grouping of any parameter.** CIP-0164, CIP-0023 and CIP-0050 are silent on it, and the placement comes from the ledger alone. The CIPs should carry it, as the reference other implementers build against. Owner: the CIP authors. Venue: CIPs.

**2. CIP-0164 states the timing parameters in seconds; on chain they are milliseconds.** This document writes milliseconds throughout. CIP-0164 is unchanged since `a2cac180`, so a follow-up PR is still needed. Owner: CIP-0164 authors. Venue: CIPs.

**3. Reference-script initial settings.** Awaiting the Parameters Committee's recommendation (Section 12.3). Owner: Parameters Committee.

**4. Leios initial settings on the hard-fork node.** The proposed set is to be run in full on the hard-fork node before the genesis file is fixed, including the 4,000,000-byte reference-script limit per EB (Section 12.1). Owner: IO.

### Closed

- **`minPoolMargin` in the constitution update.** Included. The reward logic is implemented (ledger issue [#5954](https://github.com/IntersectMBO/cardano-ledger/issues/5954), closed) and activates at v12 (Section 8).
- **The Peras parameters.** Not included. Following the Parameters Committee's recommendation of 2026-10-15, they go in a separate amendment before their activation at the intra-era v13 (Section 10).
- **Guardrail values.** All agreed and stated in CAP-12 v11 (Section 11).
