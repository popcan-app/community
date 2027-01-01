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

Only server apps have an icon, and only when a collection under a free licence has it. Each is named in `from` and in NOTICE. Phone apps show the icon Popcan reads from the installed app. The free licence is for the picture and gives no right to the mark, so a maker who objects is heard and the icon goes; nobody asks each maker before. Rule 7 says the same.

## 7. What voids a green check is everything but packs (2026-12-30)

A list of files that may turn a check green would always miss one: the pins of siblings.toml choose the code of formula, .gitattributes changes what git hands out. So a green check counts only for a change of `packs/`, `cla/` and `NOTICE`. The version of Popcan, the pins and the packs to compare with come from the base commit, read by their objects. Unknown files, links and .gitattributes are refused.

## 8. No result is a failure (2026-12-30)

A machine that ran out of time wrote nothing at night, and nobody heard of it. A pack without a result now gets its issue. Only "unknown", when a registry gave no images, changes nothing. The steps end before their jobs, so that what is there is uploaded.

## 9. What came from Popcan is under Apache-2.0 here (2026-12-30)

`packs/`, `testdata/` and `schema/pack.schema.json` came from Popcan, which is under PolyForm Shield 1.0.0. The rights holder decided that these files are under Apache-2.0 here and in the copy Popcan carries: people can mend and share packs only under a licence that lets them. No code of Popcan is among them, and its licence stays as it is.

## 10. A pack is one flat folder (2026-12-31)

The name of an app stood three times in one path, and a stranger had to open four folders to see what runs. Now each file at the top has one job and a name that says it. There are no folders for categories: the purpose stands in `pack.yaml`, and a pack that changes it keeps its address. The old tree is refused, not read.

## 11. READMEs are made (2026-12-31, amends 7)

A README written by hand said other sizes and less than the header, and nobody saw it. Popcan makes it from the files of the pack, and the check refuses an old one. What is missing goes into `steps` or `know`, where people see it in Popcan too. The lists in the front README and in NOTICE are made as well, but by the keeper after a merge: else two pull requests would always change the same lines. So a pull request with a pack changes only `packs/` and `cla/`, and a green check counts for nothing else.

## 12. One pack may be a solution (2026-12-31)

Some programs are only useful together and need each other's keys. As packs of their own people would have to join them by hand. They are one pack with parts that can be switched on and off. The three questions in RULES.md say where the line is.

## 13. A solution has an icon of its own (2027-01-01, amends 6)

Several programs have several logos, and the logo of one would say that the pack is that program. So the icon of a solution is drawn for it, without any of them. It is under the licence of this repository and has no line in `from` or NOTICE.

## 14. Films and series brings no sources (2027-01-01)

The programs in `films-and-series` are often used for what people may not have. The pack adds no search source, no account and no list, says that people answer for what they fetch, and has both ways to download off until somebody chooses one. Programs that get around a lock or a captcha stay out. Its three programs that count their use for their makers are told not to.

## 15. Packs name their alternatives (2027-01-02, ordered by the owner)

Two apps for one job are no second pack for the same app, and people want to compare them. `similar` in `pack.yaml` names the other pack and says in one sentence how this one differs. One side is enough, so that nobody has to change a pack of somebody else. The sentence is shown only on the page of the pack it stands in, and has to be fair to both. Of the packs that were here only Paperless-ngx got one, for Papra. The others share a part, such as Nextcloud and FileBrowser, or Jellyfin and Navidrome, but their packs do different jobs.
