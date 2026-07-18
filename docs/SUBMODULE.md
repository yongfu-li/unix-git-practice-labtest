# Submodule lab

Parent: [unix-git-practice](https://github.com/universal-verification-methodology/unix-git-practice)  
Library: [unix-git-shared-ip](https://github.com/universal-verification-methodology/unix-git-shared-ip)

## Instructor (once)

From the practice repo root (after shared-ip has content on GitHub):

```bash
# remove placeholder note if present
rm -rf external/README.md   # optional

git submodule add https://github.com/universal-verification-methodology/unix-git-shared-ip.git external/shared-ip
git submodule update --init --recursive
ls external/shared-ip
git add .gitmodules external/shared-ip
git commit -m "Add shared-ip submodule"
git push
```

## Students

```bash
git clone --recurse-submodules https://github.com/universal-verification-methodology/unix-git-practice.git
# or after a normal clone:
git submodule update --init --recursive
ls external/shared-ip
./scripts/run_demo.sh
```

## Common pitfalls

- Empty `external/shared-ip/` after clone → forgot `submodule update --init`
- Changing submodule commit → commit the new gitlink in the **parent** repo
