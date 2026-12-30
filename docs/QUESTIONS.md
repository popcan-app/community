# Questions

What only the maintainer can decide, each with a recommended answer. An answered question moves to docs/DECISIONS.md.

## 1. May what came from Popcan be under Apache-2.0 here?

Three things came from Popcan, where they are under PolyForm Shield 1.0.0:

- `packs/`: the server apps;
- `testdata/`: the example, the good pack and the packs that must be refused;
- `schema/pack.schema.json`: the form of `pack.yaml`.

Recommended: yes, for these files alone. The packs describe how to install free apps, and people can only mend and share them on under a licence that lets them. The other two tell what a pack is and hold no code of Popcan. Until it is answered this repository is not published and has no remote.

## 2. Who else is a keeper?

One person reads everything, so nothing moves while they are away. Recommended: a second keeper once there is somebody who has mended packs for some months.
