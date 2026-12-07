# AVM SDK 0.6.8 local qualification

[Official pinned SDK](https://github.com/gosh-sh/avm-sdk/releases/tag/avm-dev-11451d4a83c8-sdk-072352bac1c6); Rust 1.99.1. Vendored guest Rust source matches the release byte for byte. Historical SDK 0.6.7 results remain separate.

Reproduce with:

    bash scripts/install-sdk068.sh
    bash scripts/check-sdk068.sh

All WASM and wallet journeys run locally with synthetic balances. This does not qualify network deployment, real funds, production FUEL or funded migration.

## Local evidence

92 workspace tests passed. Council and receiver WASM built. The existing
payment/refund journey and maximum-capacity journey both passed, with
92 and 234 accepted replay inputs respectively. The capacity scenario
checked eight orders, four stages per order and all 64 expected receipts.
Only the original scenario signing identities execute; synthetic extra
bindings exercise capacity and are not independently validated users.
