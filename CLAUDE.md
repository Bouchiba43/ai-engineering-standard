# Instructions for agents maintaining this repository

This repository **is** the engineering standard; it is not an application. `.claude/CLAUDE.md` and `.claude/rules/standard/` are also loaded here (they are the kit being distributed): follow them, with these additions for working on the standard itself.

1. Read [CONTRIBUTING.md](CONTRIBUTING.md) before any change. Keep one place per fact; link instead of copying.
2. Every requirement uses **MUST / SHOULD / MAY**. Changing a MUST changes the major version ([CHANGELOG.md](CHANGELOG.md)).
3. Links between files are relative. `scripts/adopt.py` rewrites them when it vendors the standard into a project; links to files it does not vendor (`CLAUDE.md`, `CONTRIBUTING.md`, `LICENSE`, `scripts/`, `.github/`) become links to this repository on GitHub at the vendored version. `scripts/validate.sh` adopts into a scratch project and checks every link there too.
4. Never add project-specific secrets, hostnames, account names or private data. Examples use `example.com`, `acme`, `<placeholder>`.
5. Run `scripts/validate.sh` before committing; it must pass.
