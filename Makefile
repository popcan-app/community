FORMULA_DIR ?= ../formula
# AGAINST is the whole path of a copy of main, for the versions and names there.
AGAINST ?=
ifneq ($(AGAINST),)
export MAIN = $(AGAINST)
endif

.PHONY: check lint tree selftest documents schema packs bad bad-run pack readme lists formula

check: lint tree selftest documents formula schema bad packs

lint:
	@for f in scripts/*.sh; do bash -n "$$f" || exit 1; done

tree:
	bash scripts/tree.sh

selftest:
	bash scripts/selftest.sh

documents:
	bash scripts/documents.sh

schema:
	bash scripts/popcan.sh pack schema | diff - schema/pack.schema.json

packs:
	bash scripts/popcan.sh pack check --community --static $(if $(AGAINST),--against $(AGAINST)) packs/*

bad:
	bash scripts/bad.sh

bad-run:
	bash scripts/bad.sh --run

pack:
	@test -n "$(ID)" || { echo "name the pack: make pack ID=<id>" >&2; exit 2; }
	bash scripts/popcan.sh pack check --community $(if $(AGAINST),--against $(AGAINST)) "packs/$(ID)"

readme:
	@test -n "$(ID)" || { echo "name the pack: make readme ID=<id>" >&2; exit 2; }
	@test -n "$(POPCAN)" || { echo "set POPCAN to the path of the program popcan: the image cannot write here" >&2; exit 2; }
	"$(POPCAN)" pack readme "packs/$(ID)"

lists:
	@test -n "$(POPCAN)" || { echo "set POPCAN to the path of the program popcan: the image cannot write here" >&2; exit 2; }
	"$(POPCAN)" pack readme --lists .

formula:
	@if command -v formula >/dev/null 2>&1; then formula check "$(CURDIR)"; \
	elif [ -f "$(FORMULA_DIR)/cmd/formula/main.go" ]; then mise exec -C "$(FORMULA_DIR)" -- go run ./cmd/formula check "$(CURDIR)"; \
	else echo "formula: not installed and no checkout at $(FORMULA_DIR); clone popcan-app/formula there or set FORMULA_DIR" >&2; exit 1; fi
