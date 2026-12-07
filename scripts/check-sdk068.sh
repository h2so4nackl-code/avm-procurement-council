#!/usr/bin/env bash
# Current local qualification; never deploys, funds a wallet or contacts Shellnet.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
sdk="${1:-${AVM_SDK:-$root/.tooling/sdk068/avm-sdk-linux-x86_64}}"
sdk="$(cd "$sdk" && pwd -P)"
export PATH="$HOME/.cargo/bin:$PATH"
export RUSTUP_TOOLCHAIN=1.99.1
cd "$root"
mkdir -p evidence/sdk068
python3 scripts/sdk068_check.py "$sdk"
cargo test --workspace --locked --offline 2>&1 | tee evidence/sdk068/native.log
"$sdk/bin/avm-contract-build" build --manifest-path "$root/contracts/council/Cargo.toml" 2>&1 | tee evidence/sdk068/build-council.log
"$sdk/bin/avm-contract-build" build --manifest-path "$root/contracts/receiver/Cargo.toml" 2>&1 | tee evidence/sdk068/build-receiver.log
python3 scripts/e2e.py --sdk "$sdk" --output evidence/sdk068/guest.json
python3 scripts/sdk067_wallet_journey.py --sdk "$sdk" --project "$root" --main council --scenario capacity_e2e --maximum-council --output evidence/sdk068/capacity.json
printf '%s\n' 'PASS: pinned SDK068 native, deployment build and actual WASM qualification; not Shellnet settlement'
