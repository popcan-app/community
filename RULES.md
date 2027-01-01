# Rules for packs

## What one pack is

A pack is one app, or one solution: several programs that do one job together. When you wonder whether a program belongs into your pack or into one of its own, ask in this order and stop at the first yes:

1. Do people have **accounts of their own** in it? Then it is a pack of its own.
2. Would somebody install it **alone and be happy**? Then it is a pack of its own, and `goes_with` can name it.
3. Does it **swap keys with the others, or only help one** of them? Then it is a part of your pack, with a switch.

A program without which nothing runs, such as a database, needs no switch. Offer one only when you can say in one sentence what people gain by it and what it costs.

## The rules

1. **It does what its text says, and nothing else.** Everything that pays, sends or deletes is marked.
2. **Nothing harmful.** No stealing, no spying on others, no spam, no false reviews or accounts, no cheating people, no getting around payment, locks or age limits, nothing that is against the law where you live or where we do.
3. **Data goes to the app's own maker, or to a place the text names.** Never to you. No advertising, no counting of users.
4. **Nothing personal.** No real names, addresses, numbers, orders or screens, yours or anybody's. Popcan's Share replaces them; look once more yourself. What was pushed once is public for good: change a leaked password at once.
5. **Readable code.** Nothing hidden, nothing fetched while it runs. Popcan's own ways first; your own JavaScript in a page needs a reason.
6. **Only what you may give away.** You wrote it, or its licence allows it and `from` names it. What you add is under Apache-2.0, and you accept [CLA.md](CLA.md) once.
7. **Names and logos belong to their makers.** Use an app's name to say what the pack is for. Do not look like the maker, and add no logo except the icon of a server app, taken from a collection under a free licence and named in `from`. A solution of several programs has a picture of your own drawing, without their logos. A maker who does not want it there only has to say so.
8. **An author is a person** who wrote the pack or a good part of it, answers questions about it and is named with a GitHub login. An agent is no author; whoever presses Create answers for it. Whoever mends something may add themselves. Only you or the keeper takes your name out.
9. **Everybody understands it.** Whole sentences about what people get, without words such as container, port or volume. The person who reads is "you". Good: "Downloads for free from other people. They can see the internet address of your home." Bad: "BitTorrent client with WebUI."
10. **Shared folders have agreed names.** `Media/Films`, `Media/Series`, `Media/Music`, `Media/Audiobooks`, `Media/Podcasts` and `Media/Downloads`, or folders inside them. So one app finds what another one put there.
11. **Anybody may mend.** Be kind.
12. **We may refuse, change or take back anything.** Dangerous things: tell us privately. We stop first and talk afterwards. A maker who objects is heard the same way.

## What is refused, and why

| Refused | Why |
| --- | --- |
| Files that agents follow: `AGENTS.md`, `CLAUDE.md`, prompts, tasks, guides | A stranger's words must not steer somebody else's agents |
| Characters nobody can see, minified code, code loaded while it runs | Nobody could read what it does |
| Secrets, real mail addresses, card and account numbers | They harm whoever they belong to |
| Hosts as wide as `*.com` | Nobody could say where data goes |
| An image without its tag and digest, or `latest` | What was tested has to be what people get |
| Code from elsewhere under a licence other than MIT, BSD-2-Clause, BSD-3-Clause, ISC, 0BSD or Apache-2.0 | We could not pass it on |
| A name that looks like the name of another pack | People would take one for the other |
| A README written by hand | It is made from the other files, so it can say nothing else than they do |
| A second pack for the same app | One good pack is better: mend the one that is here. A different idea can live in a repository of your own, which anybody can add to their Popcan |

A check that refuses something names the file, the line and what to write instead. A check that is green approves nothing: a person reads every change and decides.

## Tell us privately

Something here is dangerous, shows private data or breaks the law? Write to us with [the private form](https://github.com/popcan-app/community/security/advisories/new), not in an issue. [SECURITY.md](SECURITY.md) says what to write and what happens then.
