#!/usr/bin/env bash
# Generate all 5 Oracle OPERA Cloud / OHIP CLIs from the vendored Oracle spec repo.
#
# Usage:
#   scripts/generate-all.sh                  # generate all 5
#   scripts/generate-all.sh property-ops     # generate one
#   scripts/generate-all.sh --dry-run        # dry-run all 5
#
# Requires: ~/go/bin/printing-press (v4.2.2+). Go toolchain NOT required for generation.
# Submodule pin recorded in README.md.
#
# Compatible with bash 3.2 (macOS default).

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PP="${PP:-$HOME/go/bin/printing-press}"
# Read converted OpenAPI 3 specs (Oracle ships Swagger 2; printing-press hangs on those).
# Source of truth is vendor/hospitality-api-docs/rest-api-specs; convert-specs.sh writes
# converted JSON to .openapi3/. See convert-specs.sh and README.
SPECS="$REPO_ROOT/.openapi3"
# OUT can be overridden via env var (used by `make regen-merge-*` to land in .tmp/).
OUT="${OUT:-$REPO_ROOT/cli}"

if [[ ! -d "$SPECS" ]]; then
  echo "error: $SPECS does not exist — run scripts/convert-specs.sh first (or 'make convert-specs')" >&2
  exit 3
fi

DRY_RUN=""
TARGETS=()
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN="--dry-run" ;;
    *)         TARGETS+=("$arg") ;;
  esac
done
if [[ ${#TARGETS[@]} -eq 0 ]]; then
  TARGETS=(property-ops property-config distribution nor1 oauth)
fi

# Common flags for every generation. See plan for rationale.
COMMON=(
  --spec-source official
  --owner "TH1"
  --lenient
  --max-resources 5000
  --max-endpoints-per-resource 500
  --validate=false
)

# --- spec lists --------------------------------------------------------------

PROPERTY_OPS_SPECS=(
  act ars blk blkasync bof chl cms crm crmasync csh cshasync dvm evm fof hsk
  int inv invasync lms ops par parasync rmr rsv rsvasync rtp rtpasync
)

PROPERTY_CONFIG_SPECS=(
  actcfg blkcfg crmcfg entcfg evmcfg expcfg fofcfg intcfg lov medcfg repcfg
  rmcfg rmrcfg rsvcfg
)

OAUTH_SPECS=(oauth tokenexchange)

DISTRIBUTION_SPECS=(
  distribution distributionauthentication distributioncontent
  distributiononboarding distributionpropertycontrols
  distributionreservationbook distributionreservationnotif distributionshop
)

NOR1_SPECS=(publishedUpsellOffers)

# --- generate one CLI --------------------------------------------------------
# generate_cli <cli-name> <output-dir> <spec-subdir> <bare-spec-name>...

generate_cli() {
  local name="$1"; local outdir="$2"; local subdir="$3"; shift 3
  local spec_args=()
  local count=0
  for bare in "$@"; do
    spec_args+=(--spec "$SPECS/$subdir/$bare.json")
    count=$((count + 1))
  done
  echo
  echo "=== generating $name ($count specs) ==="
  "$PP" generate \
    "${spec_args[@]}" \
    --name "$name" \
    --output "$outdir" \
    "${COMMON[@]}" \
    $DRY_RUN
}

# --- targets -----------------------------------------------------------------

run_target() {
  case "$1" in
    property-ops)
      generate_cli opera-property-ops    "$OUT/opera-property-ops"    property      "${PROPERTY_OPS_SPECS[@]}"
      ;;
    property-config)
      generate_cli opera-property-config "$OUT/opera-property-config" property      "${PROPERTY_CONFIG_SPECS[@]}"
      ;;
    oauth)
      generate_cli opera-oauth           "$OUT/opera-oauth"           property      "${OAUTH_SPECS[@]}"
      ;;
    distribution)
      generate_cli opera-distribution    "$OUT/opera-distribution"    distribution  "${DISTRIBUTION_SPECS[@]}"
      ;;
    nor1)
      generate_cli opera-nor1            "$OUT/opera-nor1"            nor1          "${NOR1_SPECS[@]}"
      ;;
    *)
      echo "unknown target: $1" >&2
      echo "valid targets: property-ops property-config distribution nor1 oauth" >&2
      exit 2
      ;;
  esac
}

for t in "${TARGETS[@]}"; do
  run_target "$t"
done
