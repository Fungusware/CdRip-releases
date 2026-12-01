# CdRip

**Copy your music CDs to a USB stick by answering a few simple questions.**

CdRip is a free Windows console app. It was made to put CDs on a USB stick for a car stereo, without the settings screens of bigger CD ripping tools.

> **Version 0.9 is a beta.** Try one CD, and play it on your stereo, before doing your whole collection.

## [Download the latest release](https://github.com/Fungusware/CdRip-releases/releases)

## Copy my CD: the easy version

For people who would rather not deal with computers. It's a full-screen window with large text: one step at a time, nothing to type, and big **Yes** and **No** buttons. It shows the CD cover (when there is one) to check it's the right album, then copies the music to the PC and a USB stick.

> **Beta.** It has only been tried with a practice CD and USB stick so far. Copy one real CD yourself before handing it to someone else.

**Install:** on a 64-bit Windows 10 or 11 PC, open **PowerShell**, paste this line and press Enter:

```powershell
irm https://raw.githubusercontent.com/Fungusware/CdRip-releases/main/install-copymycd.ps1 | iex
```

This runs [the install script](install-copymycd.ps1), which downloads Copy my CD from this page, checks the file, installs it for the current Windows user and puts a **Copy my CD** icon on the desktop. It then asks, once, for an optional email address for the gnudb backup (see below). It is not code-signed.

Afterwards, in Windows **Settings > Bluetooth & devices > AutoPlay**, choose **Take no action** for CDs and USB sticks, so other windows don't cover it. The screens say "Stuck? Phone for help."

Covers come from the [Cover Art Archive](https://coverartarchive.org); like any website, it and the Internet Archive, which stores the pictures, can see your internet address.

**Updating:** close Copy my CD and run the same line again. The version number is in the bottom right corner of every screen.

**Version history**

- **0.9.4:** a scratched CD no longer gets stuck. A song that's hard to read can be skipped, and is skipped by itself after 2 minutes on bad spots. The other songs are still copied. A good copy saved earlier on the computer is kept, and used if the song can't be read this time.
- **0.9.3:** when you've finished, an **Eject my USB stick** button says when it's safe to take the stick out.
- **0.9.2:** the CD tray opens by itself when a CD is needed, on drives that support it. The name of the song being copied is shown.
- **0.9.1:** the help message now reads "Stuck? Phone for help." The version number is shown on screen.
- **0.9.0:** first beta.

The rest of this page is about the original console version, CdRip.

## What it does

- Looks up the artist, album and song names online
- Lets you check and fix the names before it starts
- Makes tagged MP3 files at 320 or 192 kbps
- Saves them in `Artist \ Album` folders, with numbered tracks
- Saves to your PC's Music folder, and can copy to the `Music` folder on a USB stick

## What you need

- 64-bit Windows 10 or 11
- A CD or DVD drive
- An internet connection to look up names (you can type them yourself instead)
- For a car stereo, a USB stick formatted as **FAT32** usually works best. Check your car's manual.

You don't need to install .NET or anything else.

## How to use it

1. Download the ZIP from the [releases page](https://github.com/Fungusware/CdRip-releases/releases).
2. Right-click the ZIP, choose **Extract All**, and open the extracted folder.
3. Double-click **Rip CD.cmd**.
4. Put in a CD and follow the questions. Press **Enter** to accept the answer shown in brackets.
5. When it has finished, use **Eject** in Windows before pulling out the USB stick.

CdRip is not code-signed, so Windows may show a security warning. Only run a copy you downloaded from this page.

## Song names and your privacy

CdRip has no ads, accounts or tracking of its own. To find names, it sends the CD's track layout to these services. Like any website, they can also see your internet address.

- **[MusicBrainz](https://musicbrainz.org)** is tried first.
- **[gnudb](https://gnudb.org)** is a backup. Its rules require an email address with each request, so CdRip asks for yours the first time it needs the backup. Press Enter to skip it. If you type an address, it is sent to gnudb with each backup lookup, and saved on that PC in `%APPDATA%\CdRip\gnudb-email.txt`. Delete that file to remove it.

## Good to know

- Sometimes the music databases are slow or don't answer. CdRip retries, and you can always type the names yourself.
- If part of a scratched CD can't be read, CdRip warns you. That part will be silent.
- CdRip doesn't verify rips against an accuracy database, and doesn't add cover art.
- Only copy CDs that you're allowed to copy under the law where you live.

## Problems and ideas

[Open an issue](https://github.com/Fungusware/CdRip-releases/issues). Include the message shown on screen. Issues are public, so leave out your email address and other personal details.

## Licence

CdRip is free to use. Its source code is not published. See [LICENSE.txt](LICENSE.txt), and [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt) for the other software it includes, such as the LAME MP3 encoder.

---

<p align="center">
  CdRip by<br>
  <a href="https://www.fungusware.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="fungusware-horizontal-color-on-dark.svg">
      <img src="fungusware-horizontal-color-on-light.svg" alt="Fungusware" width="220">
    </picture>
  </a>
</p>
