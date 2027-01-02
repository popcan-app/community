# Community

Packs that people share for [Popcan](https://popcan.app).

Popcan gives you an Android phone and other apps on a server of your own, and lets you and your agents use them. A **pack** teaches it something new: a skill that reads your promos, a widget with your next parcel, or a whole app for your server that sets itself up. You add a pack with one press. Before that Popcan shows what the pack can do, and it works that out from the code, not from the words of its author.

## Use a pack

Open **Apps** in Popcan. Packs of this repository are there already; you need no account and nothing from this page.

- "Checked by Popcan" stands on apps for your server. A machine installed that version, signed in, wrote something and read it again.
- "Community" stands on packs for phone apps. Their authors tried them with their own accounts, and nobody else opened those apps.

Other people made these packs. Checks and a person find many mistakes, but not every bad intention, and you add them at your own risk.

<!-- packs: written by Popcan, do not edit -->

### Photos

- [Immich](packs/immich/README.md): Keeps your photos and videos, and finds them by place, face or what is in them. With parts: Find people and things.

### Films

- [Films and series](packs/films-and-series/README.md): Looks for the films and series you want, fetches them and puts them in order. With parts: Series, Films, Torrents, Usenet.
- [Jellyfin](packs/jellyfin/README.md): Plays your films and series in the browser.

### Files

- [Nextcloud](packs/nextcloud/README.md): Keeps your files, calendars and contacts, and opens them in any browser.

### Documents

- [Paperless-ngx](packs/paperless/README.md): Reads your scanned papers, so that you find each one by a word in it.
- [Papra](packs/papra/README.md): Keeps your papers in one quiet place, and finds each one by a word in it.

### Audiobooks

- [Audiobookshelf](packs/audiobookshelf/README.md): Plays your audiobooks and podcasts, and remembers where you stopped.

### Music

- [Navidrome](packs/navidrome/README.md): Plays your own music in the browser.

### Shares

- [FileBrowser](packs/filebrowser/README.md): Shows the shared folders of this server, so that you can put films, music and books into them.

### Recipes

- [Mealie](packs/mealie/README.md): Collects your recipes, plans the week and writes the shopping list.

### Notes

- [Memos](packs/memos/README.md): Keeps short notes, as quick as a message to yourself.

### News

- [FreshRSS](packs/freshrss/README.md): Collects what is new on the sites you follow, on one page without advertising.

### Bookmarks

- [Karakeep](packs/karakeep/README.md): Keeps links, texts and pictures, and finds them again.

### Passwords

- [Vaultwarden](packs/vaultwarden/README.md): Keeps your passwords on a page of your own server.

<!-- end of packs -->

## Share one

1. Build it in your own Popcan, alone or with an agent, and use it for a while.
2. Press **Share**. Popcan collects the files, records a test, replaces everything personal with invented text and shows you what becomes public. Read that page slowly.
3. Send it to your copy (fork) of this repository and press Create on the page that opens.

You can also write a pack by hand. Its folder is flat, and each file has one job; [memos](packs/memos) is a small one to look at. [AGENTS.md](AGENTS.md) shows the files, the checks and how to send it, and works for people too. The rules fit on one page: [RULES.md](RULES.md). The first time you also accept the [contributor agreement](CLA.md) with one small file; [CONTRIBUTING.md](CONTRIBUTING.md) shows it.

One keeper reads every change, so it may take a while. Nobody has to wait: your fork is a source of its own, and friends can add its address in their Popcan at once.

## Mend one

An app changed and a pack no longer works? Anybody may mend it. Raise `version` by one, say in `news` what is new and send it. You do not have the app? Send it all the same and say so; somebody who has it will try it.

## Something is wrong

- A mistake: open an issue with the name of the pack, its version and the version of the app. No screenshots with private data, please.
- Something dangerous or private: tell us [privately](SECURITY.md).
- You make an app and do not want a pack for it here: write to us the same way, and we listen.

## Licence

Everything here is under the [Apache License 2.0](LICENSE), except what a pack names in `from`, which keeps its own; [NOTICE](NOTICE) lists the icons. The apps themselves are not here and have licences of their own. Their names and logos belong to their makers, who have no part in these packs.
