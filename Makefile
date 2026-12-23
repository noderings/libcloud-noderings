# Local gate. `make check` runs what CI enforces: Ruff lint, Ruff format check and the unit tests.
# Setup once: make venv   (needs uv; or: python3 -m venv .venv && .venv/bin/pip install -e ".[test,lint]")
RUFF_VERSION := 0.17.6
# Pinned Ruff: the repo venv first, then uvx, then whatever is on PATH.
RUFF := $(if $(wildcard .venv/bin/ruff),.venv/bin/ruff,$(if $(shell command -v uvx),uvx ruff@$(RUFF_VERSION),ruff))
PYTEST := $(if $(wildcard .venv/bin/pytest),.venv/bin/pytest,pytest)

.PHONY: check lint fmt test venv hooks

check: lint test ## lint, format check and unit tests; changes no files

lint: ## Ruff rules and formatting (settings in pyproject.toml)
	$(RUFF) check .
	$(RUFF) format --check .

fmt: ## apply Ruff's safe fixes and reformat
	$(RUFF) check --fix .
	$(RUFF) format .

test: ## unit tests against the in-memory API in tests/fakeapi.py; no token needed
	$(PYTEST) tests --ignore=tests/test_live.py -q

venv: ## create .venv with the test and lint dependencies
	uv venv --allow-existing .venv
	uv pip install -p .venv -e ".[test,lint]"

hooks: ## run the lint before every git push
	git config core.hooksPath .githooks
