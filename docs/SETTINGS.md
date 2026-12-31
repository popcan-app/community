# Settings

What the keeper sets at GitHub before the first stranger comes. None of it can be kept in a file here, so check it twice a year.

## Before the repository becomes public

1. **Organization**: two-factor sign-in is required. Only the keeper may write.
2. **Actions, General**
   - Approval for running workflows: all external contributors.
   - Workflow permissions: read. "Allow GitHub Actions to create and approve pull requests" is off.
   - Allowed actions: those of GitHub and `jdx/mise-action`, pinned by commit.
   - No secrets, no variables, no machines of our own.
3. **Rules for `main`**: changes by pull request only, no force push, no deletion. Needed checks: `make check`, `Changed packs`, `Contributor agreement`. No required approval. The jobs `Packs` and `Server app` run only when there is something to check, so look at them before the merge.
4. **Rules for `withdrawn`**: only the keeper may push, no force push, no deletion.
5. **Security**: private vulnerability reports on; secret scanning and push protection on.
6. **General**: squash merging alone, the title of the pull request as the message. Wiki and discussions off.

## With each pull request

1. Before the click that starts the checks: does it change anything outside of `packs/` and `cla/`? Then a green check means nothing. Ask for a pull request without that.
2. Read "what it can do" in the summary of the job, and what the job asks a person to look at.
3. Mail, messages, codes, the shell, payments: read the code twice, with an agent beside you. The agent advises, it approves nothing.
4. A change by somebody who is no author: ask the authors named in the pack. After 14 days without an answer you decide.
5. Merge, and look at the checks of `main` after it.
6. Is the pack new, or has it another name, sentence, purpose or icon? Then run `make lists` and commit what it changed in `README.md` and `NOTICE`. The night fails while they are old.

## To take a version back

Add an entry to `withdrawn.yaml` on the branch `withdrawn` and push it. Do that first and talk afterwards. Then mend the pack or remove its folder on `main`.
