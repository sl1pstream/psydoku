# Privacy Policy — Psydoku

**Last updated:** December 15, 2026

Psydoku is a free, open-source manga reader app for Android, maintained
by sl1pstream. This policy explains what information the app handles,
where it goes, and what choices you have.

## In short

- Psydoku has no account system. There is nothing to sign up for with us,
  and we do not operate servers that store your library or reading data.
- Your library, reading progress, and settings are stored on your own
  device.
- Data only leaves your device when you use a feature that sends it
  somewhere by design — for example synchronizing to **your own** cloud
  storage, signing in to a tracker, enabling Discord Rich Presence, or
  fetching manga from a source you installed — or when you explicitly
  create a backup.
- We do not sell personal data, and the app contains no advertising.

## Information stored on your device

The app stores the following locally, in the app's private storage on
your device:

- Your library: followed manga, categories, reading progress, history,
  bookmarks, and downloads.
- Tracker links and sign-in tokens for services you connect (such as
  MyAnimeList, AniList, Kitsu, MangaUpdates, Bangumi, Shikimori, and
  others). Tokens are used only to talk to those services on your behalf.
- Cloud sync credentials and tokens for the sync service **you** choose:
  - **Google Drive:** OAuth access and refresh tokens, created when you
    sign in with Google. These stay on your device.
  - **WebDAV / Syncyomi:** the server address and credentials you enter.
    These stay on your device and are only sent to the server you
    configured.
- App settings and preferences, including an anonymous identifier used
  to distinguish sync data from your different devices.

None of this is transmitted to the Psydoku developer, and none of it is
stored on servers operated by the developer.

## Network activity and third parties

By design, the app contacts the following third parties **directly from
your device**, only when you use the related features:

- **Manga sources and extensions** you install and browse. Requests for
  covers, chapters, and pages go directly to those source websites.
  Those websites can see your IP address and the content you request,
  under their own privacy policies. The Psydoku developer does not
  receive your reading history.
- **Trackers** you link, to read and update your progress.
- **Cloud sync services you configure** (Google Drive, WebDAV, or
  Syncyomi):
  - Google Drive sync uploads a backup of your library and progress
    data (the same data contained in a local backup) to the private
    app-data area of **your own** Google Drive account, using the
    `drive.appdata` and `drive.file` scopes. It is not shared with the
    developer or anyone else.
  - WebDAV and Syncyomi sync send the same backup data to the server
    **you** specify.
- **Discord**, if you enable Discord Rich Presence: the title of the
  manga you are currently reading is sent to Discord as your status.
  It is off unless you turn it on.
- **GitHub**, to check for app updates. The check asks GitHub for the
  latest release of the Psydoku repository; GitHub receives your IP
  address as part of any HTTPS request. Depending on your build, you
  may be able to disable update checks in settings.

We do not control those third parties' handling of data and encourage
you to review their policies.

## Analytics and crash reporting

Builds distributed from this repository are compiled **without**
telemetry libraries: Firebase Analytics and Crashlytics are excluded,
and no usage analytics or crash reports are sent to the developer. If
a future build were compiled with telemetry included, it would remain
controlled by the in-app privacy switches (Settings → Security →
Privacy) and would be disabled by default; this policy would be
updated first.

## Backups

Creating a backup is always a manual action. The backup file is written
to the location you choose on your device (or to your configured sync
service when you sync). Backups contain your library and progress data
and should be treated like any other personal file.

## Data retention and deletion

- On-device data is deleted when you delete it in the app or uninstall
  the app (subject to Android's handling of external storage locations
  you have chosen, such as download folders).
- Synced data in your Google Drive app-data folder can be deleted using
  the "purge" option in the app's sync settings, or by removing the
  app's access in your Google Account permissions.
- Disconnecting a tracker or sync service in the app removes the stored
  tokens from your device. You can also revoke access from the
  service's own settings.

## Children

Psydoku is not directed at children under 13, and we do not knowingly
collect personal information from them.

## Changes to this policy

If this policy changes, the updated version will be published in this
repository with a new "Last updated" date. Material changes will be
announced in the Discord server linked below.

## Contact

Questions about this policy or about Psydoku's handling of data:

- Discord: https://discord.gg/B4kKZNHCcz
- GitHub: https://github.com/sl1pstream/psydoku
