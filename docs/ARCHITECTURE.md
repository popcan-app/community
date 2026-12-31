# Architecture

Nothing runs here but checks. Popcan fetches this repository with git, reads `packs/` and shows it; what people add is copied to their server.

## Folders

| Folder | What | Written by |
| --- | --- | --- |
| `packs/<id>/` | one pack | people |
| `packs/<id>/README.md` | its page here, made from the other files of the pack | `popcan pack readme` |
| the lists in `README.md` and `NOTICE` | all packs by purpose, and where the icons come from | `popcan pack readme --lists`, run by the keeper |
| `schema/` | the form of `pack.yaml` for editors | `popcan pack schema` |
| `testdata/example/` | a whole pack for an app that does not exist | Popcan's tests |
| `testdata/bad/<reason>[.<case>]/` | a pack that must be refused, with `main/` beside it when it is judged against an earlier state | Popcan's tests |
| `testdata/bad-run/`, `testdata/good/` | the same for mistakes only a run of the code finds, and the pack they were made from | Popcan's tests |
| `scripts/`, `.github/` | the checks | the keeper |

The branch `withdrawn` shares no history with `main` and has one file, `withdrawn.yaml`: versions that were taken back, each with a day and a reason. Popcan asks for it more often than for the packs.

```yaml
- pack: com-greenleaf-example
  versions: [3]
  on: 2027-01-10
  why: It sent the list of orders to an address its text does not name.
```

## A pack

The folder is flat: what people read (`pack.yaml`), what runs (`compose.yaml`), what Popcan sets up in it (`setup.yaml`), its own files (`files/`) and how it is tested (`test.json`) lie side by side. When Popcan installs it, the first three become one compose file, so that an app is one text that is compared, updated and brought back. The parts for the phone lie in folders named as in the workspace they go to. [AGENTS.md](../AGENTS.md) has the whole tree.

## Checks

The rules live in Popcan, in one place, and Popcan applies them again on every server. This repository only calls `popcan pack check`.

| Job | When | What |
| --- | --- | --- |
| `make check` | pull request, push | unknown files, the scripts themselves, documents, formula, schema, form of all packs and their READMEs, the packs that must be refused. No network |
| Packs | pull request, push | changed packs whole: types, tests, takes; then `testdata/bad-run` |
| Server app | pull request | a changed server app: install, first account, sign in, write, copy, read after a restart, update, remove |
| Contributor agreement | pull request | `cla/<login>.md` |
| Night | every night | all packs with the newest Popcan and newest images on both processors; one issue for each that fails or gave no result. The lists in `README.md` and `NOTICE` |

## Trust boundaries

- **A pull request** is written by a stranger, its workflow too. No job of it has a secret or a right to write. The version of Popcan, the commit of formula and the packs to compare with come from the base commit. A green check does not count when anything outside of `packs/` and `cla/` changed, and such a change is never merged together with a pack. After the merge the checks run again from `main`.
- **Code of a pack** runs in a container of its own without a network, never beside the checker, on a machine that is thrown away.
- **What a check prints** comes from packs. `scripts/quiet.sh` keeps GitHub from taking it as a command and shows it as plain text.
- **Results of the night** come from machines that ran packs. The job that writes issues takes from them only names of packs that exist and the words good and bad.
- **Names from packs** reach a shell only through environment variables, after `scripts/changed.sh` has checked their form.
