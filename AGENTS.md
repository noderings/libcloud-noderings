# libcloud-noderings

Apache Libcloud compute and DNS drivers for the NodeRings API (Python >= 3.10).

## Commands

- Full check (Ruff lint, format check, unit tests), changes no files: `make check`
- Lint only: `make lint` (`ruff check .` and `ruff format --check .`, Ruff pinned to 0.17.6)
- Lint one file: `uvx ruff@0.17.6 check src/libcloud_noderings/compute.py`
- Fix and format: `make fmt`
- Unit tests: `make test` (uses `tests/fakeapi.py`, no token; `make venv` installs the tools)
- One test: `.venv/bin/pytest tests/test_dns.py -k create_record`
- `make hooks` turns on the pre-push hook that runs `make lint`.

CI (`.github/workflows/ci.yml`) runs the same `make lint` and `make test` on Python 3.10 to 3.13.
`tests/test_live.py` calls the real API and creates real objects; it only runs with `NODERINGS_TOKEN`.

## Code that is copied in

`src/libcloud_noderings/_api/` and `tests/fakeapi.py` are the NodeRings API client shared with
other NodeRings integrations. They are copied in from another repository and excluded from Ruff.
Do not edit them here: describe the fix in an issue so it is made in every copy.

## Conventions

- Ruff settings live in `pyproject.toml`: line length 120, rules E, F, W, I, B, UP, SIM, RUF.
- The drivers follow Libcloud's driver conventions (method names, `ex_` prefix for extras,
  class-level `features` / state maps), so they can be offered to apache/libcloud later.
- No type checker runs here; the code is not annotated. Do not add partial annotations.
- Conventional Commits; `CHANGELOG.md` is written by release-please, do not edit it.

## Rules

- Never silence a check (nolint, eslint-disable, noqa, type: ignore, `as any`, rubocop:disable)
  to get green. Fix the cause. A suppression needs the specific rule name and a reason.
- Unused `# noqa` comments fail the lint (RUF100). `# pylint: disable` comments do nothing here.
