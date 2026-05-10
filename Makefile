PP        ?= $(HOME)/go/bin/printing-press
GEN_SH    := scripts/generate-all.sh
CONV_SH   := scripts/convert-specs.sh
CLI_DIR   := cli
TMP_DIR   := .tmp
OPENAPI3  := .openapi3
TARGETS   := property-ops property-config distribution nor1 oauth

.PHONY: help all convert-specs clean-openapi3 dry-run regen-all \
        $(addprefix regen-,$(TARGETS)) \
        regen-merge-all $(addprefix regen-merge-,$(TARGETS)) \
        scorecard-all $(addprefix scorecard-,$(TARGETS)) \
        mcp-audit clean-tmp

help:
	@echo "Targets:"
	@echo "  convert-specs            - convert Oracle's Swagger 2.0 specs to OpenAPI 3 (required first)"
	@echo "  dry-run                  - dry-run all 5 CLIs (no files written)"
	@echo "  regen-all                - generate all 5 CLIs from scratch"
	@echo "  regen-<name>             - generate one CLI (property-ops|property-config|distribution|nor1|oauth)"
	@echo "  regen-merge-<name>       - regen with hand-edits preserved (uses printing-press regen-merge)"
	@echo "  scorecard-<name>         - run printing-press scorecard against a CLI"
	@echo "  mcp-audit                - audit MCP surfaces across all printed CLIs"
	@echo "  clean-tmp                - remove .tmp/ scratch directory"
	@echo "  clean-openapi3           - remove .openapi3/ converted specs (force re-convert)"

# --- conversion (Swagger 2.0 → OpenAPI 3.0) --------------------------------

convert-specs:
	$(CONV_SH)

$(OPENAPI3):
	$(CONV_SH)

# --- generation -------------------------------------------------------------

dry-run: $(OPENAPI3)
	$(GEN_SH) --dry-run

regen-all: $(OPENAPI3)
	$(GEN_SH)

$(addprefix regen-,$(TARGETS)): $(OPENAPI3)
	$(GEN_SH) $(patsubst regen-%,%,$@)

# --- regen-merge (preserves hand-edits in internal/auth/, etc.) -------------
# Generates a fresh tree to .tmp/fresh-<name>/, then merges back into
# cli/opera-<name>/ via printing-press regen-merge --apply.

$(addprefix regen-merge-,$(TARGETS)):
	@name=$(patsubst regen-merge-%,%,$@); \
	freshroot=$(TMP_DIR)/fresh-$$name; \
	freshcli=$$freshroot/opera-$$name; \
	rm -rf $$freshroot; \
	mkdir -p $(TMP_DIR); \
	echo "==> generating fresh tree at $$freshcli"; \
	OUT=$$freshroot $(GEN_SH) $$name; \
	echo "==> regen-merge --apply against $(CLI_DIR)/opera-$$name"; \
	$(PP) regen-merge $(CLI_DIR)/opera-$$name --fresh $$freshcli --apply

# --- verification -----------------------------------------------------------

scorecard-all: $(addprefix scorecard-,$(TARGETS))

$(addprefix scorecard-,$(TARGETS)):
	@name=$(patsubst scorecard-%,%,$@); \
	$(PP) scorecard --dir $(CLI_DIR)/opera-$$name

mcp-audit:
	$(PP) mcp-audit

# --- housekeeping -----------------------------------------------------------

clean-tmp:
	rm -rf $(TMP_DIR)

clean-openapi3:
	rm -rf $(OPENAPI3)
