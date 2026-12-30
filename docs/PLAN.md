# Plan

## Goals

- One place for packs that people share for Popcan, which Popcan reads as it is.
- A pack is checked by machines and read by a person before it is merged.
- Anybody can share, mend and leave: a fork is a source of its own.

## Non-goals

- Ratings, comments, counts of downloads. Popcan sends nothing about packs people add.
- Payments between people.
- Packs with prompts, tasks or guides for agents.
- A store of files: apps and images stay where their makers publish them.

## Phases

1. The repository, its rules and checks, the server apps of Popcan as the first packs: written, not published.
2. A release of Popcan with `popcan pack`; its image and commit go into `.github/popcan.lock`. Until then `make check` stops with a sentence that says so: open.
3. The settings of [SETTINGS.md](SETTINGS.md), then the repository becomes public: open.
4. The first packs for phone apps, by people who use those apps: open.
