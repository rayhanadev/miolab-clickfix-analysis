# Samples

Executable samples are not committed to this repository. The Mach-O samples are published on
MalwareBazaar (abuse.ch) and referenced by SHA-256 below; the same hashes resolve on VirusTotal.
Retrieve samples only into an isolated analysis VM, and read [../HANDLING.md](../HANDLING.md) first.

## Stage-3 stealers (MioLab `macos-stealer-v2`, ad-hoc fat Mach-O)

| File | Size (B) | SHA-256 | MalwareBazaar |
|---|---|---|---|
| `Dezuboh.bin` | 723072 | `a91d954fa5a9a1f167625e7ac8314a481e32a9dbee4635533b52be21be4e508b` | <https://bazaar.abuse.ch/sample/a91d954fa5a9a1f167625e7ac8314a481e32a9dbee4635533b52be21be4e508b/> |
| `Fanave.bin` | 750400 | `f284297b7bf551617553a9c19f101b3aa55f94e3fb60cab2e596e4c287908281` | <https://bazaar.abuse.ch/sample/f284297b7bf551617553a9c19f101b3aa55f94e3fb60cab2e596e4c287908281/> |

MD5: `Dezuboh` `6dd0a512e4e25d256c19f3b41b6fa3b9`, `Fanave` `2e038a38cdf34371d2b64ddd92b971c0`.

## Stage-2 RAT (`.agnt`, ad-hoc fat Mach-O; reverse shell + clipboard clipper)

| File | Size (B) | SHA-256 | MalwareBazaar |
|---|---|---|---|
| `agnt.bin` | 330032 | `4e2c0396e96e3e5d763fdcba313ace876ca45333c7683a087698768ff2ea277f` | <https://bazaar.abuse.ch/sample/4e2c0396e96e3e5d763fdcba313ace876ca45333c7683a087698768ff2ea277f/> |

## Trojanized wallet bundles (referenced by hash)

These Electron bundles exceed MalwareBazaar's upload size limit and are not hosted there. They are
identified by hash below and should be disclosed directly to the Ledger and Trezor security teams
(see [../SECURITY.md](../SECURITY.md)). VirusTotal accepts larger files if a public copy is required.

| Bundle | Size (B) | Bundle SHA-256 | Key inner IOC |
|---|---|---|---|
| `ledger-wallet.zip` (trojan Ledger Live) | 251393464 | `c69c55e37a3b7325a7892d9af6ce91e2e719b32a40c6c9e07c7222f1d876e95a` | main exe `d067af16f5c101025913410c48b5327b37e8aa236903f6b52122c164930a3cc5`; planted `app-update.yml` `c383789cf9809290ae2a194ed44176e4fc36fbceb0260958e481a8562b0f16c9` (feed → `miov2…[.]online`) |
| `trezor-suite.zip` (trojan Trezor Suite) | 157128705 | `5c965649890d39cd889b23287e759e62bfa4fcada54fe2c852645aa0c3dfb9b8` | main exe `b31e8970defc59fa7327d08db24b82e494a6fc5a2dca9054919f0505faef7d6a` (unsigned single-arch substitution) |

## Stage-1 loaders

The loader scripts (`troubleshoot`, `Biyete`) are short shell text whose contents are a runnable
infection command, and are not committed. They are identified by hash:

| Loader | Size (B) | SHA-256 |
|---|---|---|
| `troubleshoot` (loader for `Dezuboh`) | 107 | `3f50197a39bb0ae0dc78ba6915a6c6f5b1c95b1f738b2d7e2ccbdaeb219dea4e` |
| `Biyete` (loader for `Fanave`) | 103 | `ae125ef81cf171bc8b0f6baa7d699136dcf8935a777d512b23b9706a3a016802` |
