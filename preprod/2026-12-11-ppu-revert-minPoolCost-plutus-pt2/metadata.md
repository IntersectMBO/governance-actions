**Notes (not a part of metadata)**

## Title

Revert Plutus Memory Limits and minPoolCost to Mainnet settings

## Abstract

This governance action proposes reverting the Plutus memory limits and minPool cost on Preview and Preprod to their previous values, matching the current Mainnet parameters.

The increase on Plutus memory limits was previously approved and enacted on both Preview and PreProd as part 2 of a cumulative increase of 25% following the previously enacted Preview, PreProd and Mainnet values.  
Bundled with this proposal was the decrease of the minPoolCost to 75 ada.

These bunddled changes were approved and enacted on Preview via [`gov_action1m48mcctgp0tl508e0kq4hha02j7fsukjl5xx7h5mmwr0aupxp3gsqjwupe3`](https://preview.cardanoscan.io/govAction/gov_action1m48mcctgp0tl508e0kq4hha02j7fsukjl5xx7h5mmwr0aupxp3gsqjwupe3) and Preprod via [`gov_action1ueq7eqptkyy7z58fyrrvqwr7shewl5cfgjjx6zxssgftme2q76wqqvxkqlu`](https://preprod.cardanoscan.io/govAction/gov_action1ueq7eqptkyy7z58fyrrvqwr7shewl5cfgjjx6zxssgftme2q76wqqvxkqlu) but were not approved on Mainnet [`gov_action14dr5yg75pchr2sz42djtuflpvx5qnsek29qg7s7cft8lzrqt5vrqqtqntpk`](https://cardanoscan.io/govAction/gov_action14dr5yg75pchr2sz42djtuflpvx5qnsek29qg7s7cft8lzrqt5vrqqtqntpk)

## Motivation

The proposed increase to Plutus memory limits and decrease minPoolCost were implemented on Preview and Preprod. However, the corresponding governance action on Mainnet did not pass.

To maintain consistency across networks, the memory limits and minPoolCost on Preview and Preprod will be reverted to the values currently in effect on Mainnet.

Preview parameters were reset to Mainnet values via [`gov_action1xurkmejqz7dnsdrnplstzp48t8r2pv7mf30t9am8yt62w0ql00fqqnasc9f`](https://preview.cardanoscan.io/govAction/gov_action1xurkmejqz7dnsdrnplstzp48t8r2pv7mf30t9am8yt62w0ql00fqqnasc9f).

## Rationale

This action will *decrease* the following Plutus memory limits:

* `maxTxExecutionUnits[memory]`: from 17,500,000 to 16,500,000 units.  
* `maxBlockExecutionUnits[memory]`: from 77,500,000 to 72,000,000 units.

and *increase* `minPoolCost`: from 75 ada (75,000,000 lovelace) to 170 ada (170,000,000 lovelace).

These changes will restore the previous memory limits and minPoolCost settings and ensure consistency between Preview, Preprod and Mainnet in line with the Technical Steering Committee's endorsement.

Aligning Preview and Preprod with Mainnet ensures that testing and validation take place under the same Plutus execution limits used in production. This provides more predictable results for developers and helps identify potential execution-limit issues before changes are deployed to Mainnet.

## References

* [Preview: Reduce minPoolCost to 75 ada and increase Plutus Memory Limits (Part 2)](https://preview.cardanoscan.io/govAction/gov_action1m48mcctgp0tl508e0kq4hha02j7fsukjl5xx7h5mmwr0aupxp3gsqjwupe3)  
* [PreProd: Reduce minPoolCost to 75 ada and increase Plutus Memory Limits (Part 2)](https://preprod.cardanoscan.io/govAction/gov_action1ueq7eqptkyy7z58fyrrvqwr7shewl5cfgjjx6zxssgftme2q76wqqvxkqlu)  
* [Mainnet: Reduce minPoolCost to 75 ada and increase Plutus Memory Limits (Part 2)](https://cardanoscan.io/govAction/gov_action14dr5yg75pchr2sz42djtuflpvx5qnsek29qg7s7cft8lzrqt5vrqqtqntpk)  
* [TSC Meeting Minutes Recommending Reverting Changes](https://committees.docs.intersectmbo.org/intersect-technical-steering-committee/meeting-minutes/2026-tsc-meeting-minutes/meeting-minutes-september-16-2026)

## Authors

* Intersect
