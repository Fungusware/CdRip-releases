# CdRip

**Copy your music CDs to a USB stick by answering a few simple questions.**

CdRip is a free Windows console app. It was made to put CDs on a USB stick for a car stereo, without the settings screens of bigger CD ripping tools.

> **Version 0.9 is a beta.** Try one CD, and play it on your stereo, before doing your whole collection.

## [Download the latest release](https://github.com/Fungusware/CdRip-releases/releases)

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
