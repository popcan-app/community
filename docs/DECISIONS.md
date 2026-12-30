# Decisions

Numbered and dated; a later decision supersedes an earlier one by number, never by silent edit (docs/RULES.md WORK-6).

## 1. A repository of content (2026-12-30)

There is no code to build here, so the repository has the stack `content` in formula: no toolchain, no release, no version. Popcan reads `main` as it is.

## 2. The rules for packs live in Popcan (2026-12-30)

A second checker here would drift from the one on people's servers. The checks here call Popcan at a fixed digest. `testdata/bad/` proves that this Popcan still refuses what it has to.

## 3. Checks without rights (2026-12-30)

Everything runs on `pull_request`, without secrets, without a shared cache and with actions pinned by commit. A pull request can therefore turn its own check green, but can take nothing. A person reads it before the merge, and `main` is checked again after it.

## 4. Server apps may take longer than eight minutes (2026-12-30)

TEST-12 wants every job of a push within eight minutes. The machine test installs a real app, starts it several times and updates it, so its job may take up to 45. It runs only for server apps a pull request changes, one machine for each. How long it takes is not measured yet.

## 5. Green checks instead of an approval (2026-12-30)

GitHub lets nobody approve their own change. With one keeper a required approval would lock the keeper out, so the rules of `main` ask for green checks, and only the keeper may merge.

## 6. Icons (2026-12-30)

Only server apps have an icon, and only when a collection under a free licence has it. Each is named in `from` and in NOTICE. Phone apps show the icon Popcan reads from the installed app.
