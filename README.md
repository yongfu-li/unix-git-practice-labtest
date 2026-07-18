# unix-git-practice

[![GitHub](https://img.shields.io/badge/GitHub-unix--git--practice-181717?logo=github)](https://github.com/universal-verification-methodology/unix-git-practice)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-green?logo=creativecommons&logoColor=white)](LICENSE)
[![Template](https://img.shields.io/badge/type-GitHub%20template-blue)](https://github.com/universal-verification-methodology/unix-git-practice/generate)
[![Course](https://img.shields.io/badge/course-learn__unix__git-0A9EDC)](https://github.com/universal-verification-methodology/learn_unix_git)
[![Submodule](https://img.shields.io/badge/submodule-unix--git--shared--ip-orange)](https://github.com/universal-verification-methodology/unix-git-shared-ip)
[![Shell](https://img.shields.io/badge/shell-bash%20%7C%20Make-8b4513)](Makefile)

**unix-git-practice** is a small, runnable project template for learning Unix shell habits and GitHub workflows in a digital-design context. It ships a familiar `src/` · `tb/` · `scripts/` layout, stub Make targets (no EDA tools required), pre-push checks, and an optional shared-IP **Git submodule** so students can practice clone → edit → commit → push → pull request → submodule init on a real remote.

This repository is the hands-on sandbox for [`learn_unix_git`](https://github.com/universal-verification-methodology/learn_unix_git). Browser concept labs live in the companion [`platform/`](https://github.com/universal-verification-methodology) learning monorepo (`platform/tools/`). Prefer **Use this template** for a writable copy; cloning the org template is fine for read-only exploration.

## Table of contents

- [Why this sandbox](#why-this-sandbox)
- [What you get](#what-you-get)
- [Quick start](#quick-start)
- [Typical student workflow](#typical-student-workflow)
- [Project layout](#project-layout)
- [Make targets](#make-targets)
- [Scripts](#scripts)
- [Submodule (shared-ip)](#submodule-shared-ip)
- [Environment file](#environment-file)
- [Companion materials](#companion-materials)
- [Known limitations](#known-limitations)
- [License](#license)

## Why this sandbox

Course examples inside `learn_unix_git` teach commands locally. They do not safely support:

| Gap | Why it matters |
|-----|----------------|
| **Write access for every student** | Pushing to the curriculum repo would pollute shared history |
| **Pull-request practice** | PRs need a personal fork or template copy |
| **Submodules as IP reuse** | Needs a second real repository, not a nested folder |
| **Submission-shaped layout** | Students should rehearse `src/` / `tb/` / `logs/` / `.gitignore` before Verilog courses |

**Design principle:** keep the template tiny and deterministic; put conceptual simulators (VFS, Git DAG, conflict UI) in the browser platform; put remotes, Make, and submodules here.

## What you get

| Piece | Role |
|-------|------|
| **GitHub template** | One-click writable student copies |
| **Make stubs** | `build` / `test` / `clean` without foundry tools |
| **`scripts/run_demo.sh`** | Smoke-check layout, optional `.env`, submodule presence |
| **`scripts/check_ready.sh`** | Pre-push gates (clean tree, ignore rules, demo exit 0) |
| **`external/shared-ip`** | Submodule → [`unix-git-shared-ip`](https://github.com/universal-verification-methodology/unix-git-shared-ip) |
| **CC BY 4.0** | Clear reuse for teaching and forks (with attribution) |

## Quick start

### Option A — Use this template (recommended for coursework)

1. Open https://github.com/universal-verification-methodology/unix-git-practice  
2. Click **Use this template** → create under your account  
3. Clone **your** copy with submodules:

```bash
git clone --recurse-submodules https://github.com/<YOU>/unix-git-practice.git
cd unix-git-practice
make test
bash scripts/check_ready.sh
```

### Option B — Clone the org template (explore only)

```bash
git clone --recurse-submodules \
  https://github.com/universal-verification-methodology/unix-git-practice.git
cd unix-git-practice
make help
make test
bash scripts/run_demo.sh
```

If `external/shared-ip` is empty after a plain clone:

```bash
git submodule update --init --recursive
```

Scripts are invoked with `bash …` so they work even when the executable bit is unset (common after Windows pushes).

## Typical student workflow

```text
template / fork  →  checkout -b lab1  →  edit src/
        →  make test  →  bash scripts/check_ready.sh
        →  commit  →  push -u origin lab1  →  open PR → main
```

Detailed submodule notes: [`docs/SUBMODULE.md`](docs/SUBMODULE.md)  
Runbook: [`docs/NOTES.md`](docs/NOTES.md)

## Project layout

```text
unix-git-practice/
├── src/                 # sample RTL-style sources
│   ├── main.v
│   └── alu.v
├── tb/                  # testbench stub
│   └── test_main.v
├── scripts/
│   ├── run_demo.sh      # smoke check
│   ├── check_ready.sh   # pre-push gates
│   └── README.md
├── external/
│   └── shared-ip/       # git submodule (unix-git-shared-ip)
├── docs/
│   ├── NOTES.md
│   └── SUBMODULE.md
├── Makefile
├── .env.example
├── .gitignore
├── .gitmodules
├── LICENSE
└── README.md
```

Generated `build/` and `logs/` are gitignored — do not commit them.

## Make targets

| Target | Action |
|--------|--------|
| `make help` | List targets |
| `make build` | Write stub object under `build/` |
| `make test` | Build + run demo; tee output to `logs/run.log` |
| `make demo` | `bash scripts/run_demo.sh` |
| `make clean` | Remove `build/` and `logs/` |

## Scripts

| Script | Purpose |
|--------|---------|
| `bash scripts/run_demo.sh` | Verify `src/` / `tb/`, load `.env` if present, note submodule |
| `bash scripts/check_ready.sh` | Fail if dirty tree, tracked build/logs, weak `.gitignore`, or demo fails |

## Submodule (shared-ip)

Parent repo pins a commit of [`unix-git-shared-ip`](https://github.com/universal-verification-methodology/unix-git-shared-ip) at `external/shared-ip`.

```bash
git submodule update --init --recursive
ls external/shared-ip
cat external/shared-ip/VERSION
```

Students normally **do not** push to the shared-ip repo; they only consume the pinned commit. Instructors bump the pin when the library changes.

## Environment file

```bash
cp .env.example .env
# edit TOOLS=...
bash scripts/run_demo.sh   # reports TOOLS if loaded
```

`.env` is gitignored.

## Companion materials

| Resource | Link |
|----------|------|
| Course curriculum | [`learn_unix_git`](https://github.com/universal-verification-methodology/learn_unix_git) |
| Course sandbox index | [`SANDBOX.md`](https://github.com/universal-verification-methodology/learn_unix_git/blob/main/SANDBOX.md) |
| Shared-IP library | [`unix-git-shared-ip`](https://github.com/universal-verification-methodology/unix-git-shared-ip) |
| Browser labs (monorepo) | `platform/tools/` in the learning workspace |

## Known limitations

- Make/`run_demo` are **pedagogical stubs**, not a real simulator flow  
- Remotes require your own template/fork for `git push`  
- Interactive editors (`vim`/`nano`) run on your machine after clone — not in the browser  
- Full command catalogs remain in `learn_unix_git` module docs  

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — see [`LICENSE`](LICENSE).
