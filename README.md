<div align="center">

<a href="https://discord.gg/B4kKZNHCcz">
  <img width=200px height=200px src="./.github/readme-images/app-icon.png"/>
</a><br/>
 <h1 align="center"> Psydoku </h1>

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20server-7389D8?style=flat&logo=discord&logoColor=FFFFFF)](https://discord.gg/B4kKZNHCcz)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg?style=flat)](/LICENSE)
[![Android](https://img.shields.io/badge/Android-8.0%2B-a4c639?style=flat&logo=android&logoColor=FFFFFF)](#)
<br/>
<a href="https://apps.obtainium.imranr.dev/redirect?r=obtainium://add/https://github.com/sl1pstream/psydoku"><img src="./.github/readme-images/obtainium-badge.png" width="140" height="40" alt="Add to Obtainium"></a>
<a href="https://rookieenough.github.io/Orion-Data/app/?id=psydoku"><img src="https://raw.githubusercontent.com/RookieEnough/Orion-Store/main/assets/orion-badge.png" width="140" height="40" alt="Get it on Orion Store"></a>

*Requires Android 8.0 or higher.*

<div align="left">

A free and open source manga reader, based on [Komikku](https://github.com/komikku-app/komikku) (itself based on TachiyomiSY & Mihon/Tachiyomi). Psydoku is a downstream rebrand of [sl1pstream/komikku-testing](https://github.com/sl1pstream/komikku-testing): its `main` branch bridges in that fork's `integration/search-trackers` branch and layers Psydoku branding (application id `app.psydoku`, name and icon) on top via a product flavor and resource overlay.

## Download

Signed test builds are built from this repository's `main` branch (`./gradlew assemblePsydokuReleaseTest`, then signed - see *Building* below). Signed APKs are published on the [Releases page](https://github.com/sl1pstream/psydoku/releases).

## Features

### Psydoku additions (from sl1pstream's integration branch):
- `Custom range` downloading from the manga screen Download menu: pick a starting then ending chapter and everything in between downloads (ported from Yokai/TachiyomiJ2K).
- Achievements: a 51-achievement catalog (ported from Houri) with toasts, sounds, tier animations, a rotating chapter goal, and completion/length badges.
- Extra trackers: Comick, MangaBaka and a local server-backed tracker, plus user-configurable tracker order.
- Rich image share cards for manga (Settings > Appearance > Share card options).
- Opt-in keep-alive foreground service (Settings > Advanced) so library updates are not killed by battery optimization.
- Custom covers stored in the storage location's `covers` folder next to `downloads`, surviving reinstalls and backups.
- Silent extension uninstall via Shizuku (ported from Kahon), with a "Shizuku is not running" toast instead of the system dialog.
- Reading Recap: monthly/yearly recap stories on the Statistics page (auto-advancing pages you can save as images, swipe down to close), a 12-month chart and activity heatmap, backed by append-only per-session reading events.
- Floating navigation bar (on by default, ported from Neiro): a pill tab bar that floats over the bottom edge with the selected tab's label shown only when it fits. Settings > Appearance has a glass style menu - Normal (default), Frosted glass, or Liquid glass - with an adjustable blur level; the selected style applies to both the floating navigation bar and the toasts. Glass toasts render as a blurred pill above the floating navigation bar with fade in/out. Liquid glass is a refraction shader ported from Morphe Manager: it bends and magnifies what is behind its edge like a lens, with chromatic edge dispersion and a clear tint, no outline around the glass, a darker, slightly stronger tint in light mode with a faint bottom glow and a lighter toast, and no blur, while Frosted glass has the adjustable blur (Android 13 and newer; older versions fall back to frosted glass).
- Global search language filter: a "Languages" chip next to Pinned, All and Has results opens a multi-select drop-down of the languages of your enabled sources (including Multi-language and Other). Language names are shown in the device's language with their flag emoji before the name (e.g. "🇯🇵 Japanese"). Excluded languages are not searched; with none selected, every language is searched.
- Library filter: a "Merged" tri-state filter (All / Only / Exclude) on the Library Filter tab, placed under Downloaded, for library entries using the Merge feature.
- Library filter: a "Stale" tri-state filter (All / Only stale / Hide stale) on the Library Filter tab, placed under Completed, with a configurable threshold (number plus days/weeks/months/years, default 30 days); titles with no chapter release date are not counted as stale.

### Komikku's unique features:
- `Suggestions` automatically showing source-website's recommendations / suggestions / related to current entry for all sources.
- `Hidden categories` to hide yours things from *nosy* people.
- `Auto theme color` based on each entry's cover for entry View & Reader.
- `App custom theme` with `Color palettes` for endless color lover.
- `Bulk-favorite` multiple entries all at once.
- Source & Language icon on Library & various places. (Some language flags are not really accurate)
- `Feed` now supports **all** sources, with more items (20 for now).
- Fast browsing (for who with large library experiencing slow loading)
- Grouped entries in Update tab (inspired by J2K).
- Update notification with manga cover.
- Auto `2-way sync` progress with trackers.
- Chips for `Saved search` in source browse
- `Panorama cover` showing wide cover in full.
- `Merge multiple` library entries together at same time.
- `Range-selection` for Migration.
- Ability to `enable/disable repo`, with icon.
- `Update Error` screen & migrating them away.
- `to-be-updated` screen: which entries are going to be checked with smart-update?
- `Search for sources` & Quick NSFW sources filter in Extensions, Browse & Migration screen.
- `Feed` backup/restore/sync/re-order.
- Long-click to add/remove single entry to/from library, everywhere.
- Docking Read/Resume button to left/right.
- In-app progress banner shows Library syncing / Backup restoring / Library updating progress.
- Auto-install app update.
- Configurable interval to refresh entries from downloaded storage.
- Forked from SY so everything from SY.
- Always up-to-date with Mihon & SY
- More app themes & better UI, improvements...


<details>
  <summary>Features from Mihon / Tachiyomi</summary>

#### All up-to-date features from Mihon / Tachiyomi (original), include:

* Online reading from a variety of sources
* Local reading of downloaded content
* A configurable reader with multiple viewers, reading directions and other settings.
* Tracker support: [MyAnimeList](https://myanimelist.net/), [AniList](https://anilist.co/), [Kitsu](https://kitsu.app/), [MangaUpdates](https://mangaupdates.com), [Shikimori](https://shikimori.io), [Bangumi](https://bgm.tv/)
* Categories to organize your library
* Light and dark themes
* Schedule updating your library for new chapters
* Create backups locally to read offline or to your desired cloud service
* Continue reading button in library

</details>

<details>
  <summary>Features from Tachiyomi SY</summary>

#### All features from TachiyomiSY:
* Feed tab, where you can easily view the latest entries or saved search from multiple sources at same time.
* Automatic webtoon detection, allowing the reader to switch to webtoon mode automatically when viewing one
* Manga recommendations, uses MAL and Anilist, as well as Neko Similar Manga for Mangadex manga (Thanks to Az, She11Shocked, Carlos, and Goldbattle)
* Lewd filter, hide the lewd manga in your library when you want to
* Tracking filter, filter your tracked manga so you can see them or see non-tracked manga, made by She11Shocked
* Search tracking status in library, made by She11Shocked
* Custom categories for sources, liked the pinned sources, but you can make your own versions and put any sources in them
* Manga info edit
* Manga Cover view + share and save
* Dynamic Categories, view the library in multiple ways
* Smart background for reading modes like LTR or Vertical, changes the background based on the page color
* Force disable webtoon zoom
* Hentai features enable/disable, in advanced settings
* Quick clean titles
* Source migration, migrate all your manga from one source to another
* Saving searches
* Autoscroll
* Page preload customization
* Customize image cache size
* Batch import of custom sources and featured extensions
* Advanced source settings page, searching, enable/disable all
* Click tag for local search, long click tag for global search
* Merge multiple of the same manga from different sources
* Drag and drop library sorting
* Library search engine, includes exclude, quotes as absolute, and a bunch of other ways to search
* New E-Hentai/ExHentai features, such as language settings and watched list settings
* Enhanced views for internal and integrated sources
* Enhanced usability for internal and delegated sources

Custom sources:
* E-Hentai/ExHentai

Additional features for some extensions, features include custom description, opening in app, batch add to library, and a bunch of other things based on the source:
* 8Muses (EroMuse)
* Mangadex
* NHentai
* Puruin
* LANraragi

</details>

## Issues, Feature Requests and Contributing

For questions, bug reports and feature requests, please use the [Discord server](https://discord.gg/B4kKZNHCcz). Pull requests are welcome within this repository; for major changes, please open an issue first to discuss what you would like to change. Upstream issues are tracked in the [Komikku](https://github.com/komikku-app/komikku/issues) and [Mihon](https://github.com/mihonapp/mihon/issues) repositories.

<details><summary>Contributing</summary>

See [CONTRIBUTING.md](./CONTRIBUTING.md).

</details>

<details><summary>Code of Conduct</summary>

See [CODE_OF_CONDUCT.md](./CODE_OF_CONDUCT.md).

</details>

## Building and bridging

This repository's `main` branch bridges in `integration/search-trackers` from
[sl1pstream/komikku-testing](https://github.com/sl1pstream/komikku-testing) (the `source`
remote) and applies Psydoku branding on top: the `psydoku` product flavor
(`applicationId = "app.psydoku"`) and the `app/src/psydoku/` resource overlay (app name,
launcher icon, More-tab logo). Because the branding lives in the flavor overlay, bridging
merges never overwrite it. `README.md` additionally uses the `ours` merge driver (see
`.gitattributes`) so upstream bridge merges always keep this branded README; run once per
clone:

```bash
git config merge.ours.driver true
git config rerere.enabled true   # replay previous conflict resolutions when they recur
```

Bridge and build:

```bash
git fetch source
git checkout main
git merge source/integration/search-trackers
./gradlew assemblePsydokuReleaseTest
```

`releaseTest` builds are minified and resource-shrunk like `release` (Psydoku setting; keep it on bridge merges) and include the in-app updater (Settings → About → Check for updates),
which checks the GitHub releases of [sl1pstream/psydoku](https://github.com/sl1pstream/psydoku).
APKs land in `app/build/outputs/apk/psydoku/releaseTest/`. Sign the `*-unsigned.apk`
outputs with `apksigner` (debug keystore for test builds), or use
`scripts/sign-release-test-apks.sh`, which produces installable
`*-signed-<version>.apk` files. The `psydoku` flavor appends the build date/time to the
version name (e.g. `1.14.2.20261218.1437`), based on whatever version the bridged
integration branch carries.

<div align="center">

### Credits

Thank you to all the people who have contributed to Komikku, Mihon/Tachiyomi and TachiyomiSY, whose work Psydoku is built on:

<a href="https://github.com/komikku-app/komikku/graphs/contributors">
    <img src="https://contrib.rocks/image?repo=komikku-app/komikku" alt="Komikku app contributors" title="Komikku app contributors" width="800"/>
</a>

### Disclaimer

The developer(s) of this application does not have any affiliation with the content providers available, and this application hosts zero content.

### Artwork note

The Psyduck imagery used for this app's icon and branding (the illustration of Psyduck reading a newspaper) is not my work. All rights to that artwork are reserved by their respective holders. I am in no way, shape, or form trying to take credit for work that does not belong to me, nor do I intend to profit because of said work appearing in this app; it is used here purely as personal branding for this unofficial build.

<div align="left">

## License

    Copyright 2015 Javier Tomás

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
