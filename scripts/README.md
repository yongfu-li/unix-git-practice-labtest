# scripts/

| Script | Purpose |
|--------|---------|
| `run_demo.sh` | Smoke-check project layout / optional `.env` / submodule |
| `check_ready.sh` | Pre-push style gates |

Prefer invoking with Bash so the executable bit is not required:

```bash
bash scripts/run_demo.sh
bash scripts/check_ready.sh
make test    # uses bash scripts/run_demo.sh
```

Optional (Unix / Git Bash):

```bash
chmod +x scripts/*.sh
./scripts/run_demo.sh
```
