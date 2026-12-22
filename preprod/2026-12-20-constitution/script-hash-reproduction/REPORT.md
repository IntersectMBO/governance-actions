# Guardrails Script hash: reproduction from the merged commit

Date: 2026-12-17
Run by: the CAP editor of the Constitutional Amendment Portal, on a machine separate from the author's
Subject: the Guardrails Script for the CAP-12 New Constitution governance action

## Result

The script hash reproduces.

| | Value |
| :-- | :-- |
| Script hash from this build | `e623a8691d4dbff81fac6c1c231d0482f1f20a9e6afe4d021b104977` |
| Script hash in the metadata | `e623a8691d4dbff81fac6c1c231d0482f1f20a9e6afe4d021b104977` |
| Match | Yes |

The script file written by this build is byte for byte identical to the file
provided by the CAP-12 author, `guardrails-script-dijkstra-e623a869.plutus`.

| File | Size | SHA-256 |
| :-- | :-- | :-- |
| This build (`guardrails-rebuilt.plutus`) | 5,759 bytes | `701fda8144a0b1242e77ba7f57d44534e33ae64d7ef2f4600330fc8cbc902c32` |
| Author's file | 5,759 bytes | `701fda8144a0b1242e77ba7f57d44534e33ae64d7ef2f4600330fc8cbc902c32` |

## What was built

- Repository: `https://github.com/IntersectMBO/plutus`
- Commit: `3aa9fa516d6a741bd9cf4eb286120101e9780160`
  ("Guardrail: configure the Dijkstra constitution draft v11", pull request
  8100, merged 2026-12-17 01:28 UTC)
- Checkout: fetched at exactly that commit, no local changes
  (`git status` reported nothing)
- Guardrail configuration used by the build:
  `cardano-constitution/data/defaultConstitution.json`,
  SHA-256 `5177a492f94a151a33308a831c1b682ac63307284bcfc03a9acb28a9c8577037`
- The README at that commit states that this configuration follows the
  constitution text with BLAKE2b-256 hash
  `0caef103dc5996c6308e1cceb3911825d480fa552676277ef66b7481faea7cc2`.
  That is the hash of `cardano-constitution-3.txt`, the proposed Constitution.

## How it was built

The steps are the ones in `cardano-constitution/README.md` at that commit,
sections "Running the tests" and "Building the script".

1. Enter the repository's GHC 9.6 Nix shell: `nix develop .#ghc96`
2. `cabal update`
3. `cabal run cardano-constitution:exe:create-json-envelope -- ../guardrails.plutus`

The exact commands are in `repro.sh` in this folder. The full output is in
`build.log`. In the published copy of the log, the local user name in file
paths has been replaced with `builder`; nothing else in the log is changed.

| | |
| :-- | :-- |
| Compiler | GHC 9.6.7 |
| cabal | 3.12.1.0 |
| Nix | 2.36.1, single-user install |
| System | Ubuntu 24.04.4 LTS under WSL 2 on Windows 11, x86_64 |
| Started | 2026-12-17 16:51:30 UTC |
| Finished | 2026-12-17 17:14:31 UTC |
| Exit code | 0 |

Nix was installed fresh for this build. Nothing was reused from an earlier
build, and nothing was copied from the author.

## How the hash was computed

The README computes the hash with `cardano-cli hash script`. That tool is not
part of the repository's build shell, so the hash was computed in two ways.

1. With `cardano-cli`, as the README states. Version 11.8.0.0 for x86_64 Linux
   was taken from the official release at
   `https://github.com/IntersectMBO/cardano-cli/releases/tag/cardano-cli-11.8.0.0`
   and checked against the published checksum
   (`7227d5512a19b78ddec7375298802c759a5224ffcd5ebe460302081be7f0e1d2`).

       cardano-cli hash script --script-file guardrails.plutus
       e623a8691d4dbff81fac6c1c231d0482f1f20a9e6afe4d021b104977

2. Directly from the script, by the rule the ledger uses for a Plutus V3
   script:

       BLAKE2b-224( 0x03 || script bytes )

   where the script bytes are the `cborHex` field of the envelope file, decoded
   from hexadecimal (2,827 bytes).

Both give `e623a8691d4dbff81fac6c1c231d0482f1f20a9e6afe4d021b104977`. The
rebuilt file and the author's file are identical, so the result holds for both.

## What this does and does not show

It shows:

- The source at the merged commit, built with the documented method and
  compiler, produces exactly the script whose hash is in the metadata.
- The build is reproducible on a second machine with a clean environment.

It does not show:

- That the script enforces the guardrails correctly. That is the subject of the
  test suite and the test report, not of this check.
- That the configuration matches the constitution text. The README states the
  constitution hash it follows, but comparing each configured limit with the
  text is a separate check.

## Files in this folder

| File | SHA-256 |
| :-- | :-- |
| `REPORT.md` | this report |
| `repro.sh` | `f3793295172bdbeaa311cafb445ea646c74b746a7a0f72222551f3a48abff1a8` |
| `build.log` | `1c749319979b07a154427665f0665b84088109ff3edfce74676c027aa2469267` |
| `guardrails-rebuilt.plutus` | `701fda8144a0b1242e77ba7f57d44534e33ae64d7ef2f4600330fc8cbc902c32` |

## Statement in the governance action metadata

The metadata of the governance action records this check as follows:

> Reproduction of the hash from the merged commit: on 2026-12-17 the CAP editor
> compiled the script from commit 3aa9fa516d6a741bd9cf4eb286120101e9780160 with
> GHC 9.6.7, following the build instructions in the repository, and obtained
> the same hash (see "References").
