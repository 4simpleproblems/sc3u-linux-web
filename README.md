[Versión en Castellano](README-ES.md)

# Native SimCity 3000 Unlimited for modern GNU/Linux distributions

This is just one of the results of a [project](https://hackweek.suse.com/16/projects/old-games-on-modern-linux) for the [16th SUSE Hackweek](https://hackweek.suse.com/16/projects).

Since running Loki and other old native and propietary games can be a challenge, we decided to research a little how much effort could take prepare such games to run on moderm GNU/Linux distributions.

## Challenges

For SimCity 3000 the biggest problems were:

- SimCity 3000 is 32 bits
- It does not work with current glib versions. This can be avoided with [Loki Compatibility Libraries](http://www.improbability.net/loki/)
- The patch 2.0 is not able to run because of changes to the POSIX standards
- The sound uses OSS and it is not able to use padsp, aoss or esdcompat neither at openSUSE 42.3 or Debian SID

## Web Runner (New!)

You can now run SimCity 3000 Unlimited (Linux Version) directly in your browser using the included Web Runner, powered by [v86](https://github.com/copy/v86).

### How to use:
1. Go to the GitHub Pages deployment of this repository (e.g., `https://your-username.github.io/sc3u-linux/`).
2. You will need a **Bootable Linux ISO**. We recommend [Damn Small Linux 4.4](http://distro.ibiblio.org/damnsmall/current/dsl-4.4.10.iso) (~50MB) as it uses an older kernel compatible with the game out-of-the-box.
3. You will need your **SimCity 3000 Unlimited Linux ISO** (or disk image).
4. Load both files in the web interface and click "Start Emulator".
5. Follow the on-screen instructions to mount the game CD and install/play.

### Local Setup
To run the web version locally:
1. Run `./setup-web.sh` to download the necessary emulator files (v86, BIOS).
2. Serve the `docs/` directory using a local web server (e.g., `python3 -m http.server -d docs`).
3. Open `http://localhost:8000` in your browser.

---

## Native Installation Instructions (Legacy)


### Get the game

First of all, you need the original CD or an ISO image from the original CD.

If you do not have it, try one of the following links:

* [Amazon](https://www.amazon.com/s/ref=bl_sr_software?_encoding=UTF8&node=229534&field-brandtextbin=Loki%20Entertainment%20Software)
* [Linux-Discount](http://www.linux-discount.de/software/games/LokiSoft)
* [ixsoft](http://www.ixsoft.de/cgi-bin/web_store.cgi?ref=Catalogs/de/software-games-catalog.html)
* [Linux-Onlineshop](https://www.linux-onlineshop.de/index.php?page=categorie&cat=1&next_page=1) 

### Install the game

Insert the CD or mount the image, and then use a terminal to proceed to the directory where the CD/image is mounted and run:


```bash
sudo linux32 ./setup.sh
```

Use the default paths for installation when required, and answer **y** to the different questions about what to install (that way you will not need the CD or the ISO to run the game)

### Patch the game

Clone this repository (if you are reading this file at GitHub WebUI), and proceed to the directory where the local clone is stored (using a terminal)

Make sure you have the required tools installed. The names of the packages that provides them depends on your distributions:

- curl
- cat
- patch
- tar

Run:


```bash
./sc3u-patcher.sh
```

The script will take care of everything, asking for your password to use sudo when required. It will start the official SimCity 3000 2.0 patch for you (after patching it), so you just need to follow the assitant.

Provided that there were no errors, you are ready to run SimCity 3000.

### But I do not have sound!

Yes, if you are using [PulseAudio](https://www.freedesktop.org/wiki/Software/PulseAudio/) (most people at this moment), there is a final step.

Since the game requires OSS (so far I was not able to make it work with padsp, aoss or esdcompat), you will need to use a software that is able to emulate OSS devices and send the audio to PulseAudio.

You need [osspd](https://sourceforge.net/projects/osspd/).

#### openSUSE/SUSE

You can proceed to [openSUSE downloads](https://software.opensuse.org/download.html?project=home%3Ajuliogonzalez%3Abranches%3Ahome%3Aelvigia&package=ossp) and select your distribution for One Click Install. Then add yourself to the system group ```audio```, restart your session and you will be able to run SimCity 3000 with audio.

#### Debian/Ubuntu

Install osspd and the backend for PulseAudio:

```bash
apt-get install osspd osspd-pulseaudio
```

#### Enabling osspd on boot

* systemd (openSUSE and modern Debian)

  ```bash
  sudo systemctl enable osspd
  ```

* SysVinit (Debian)

  ```bash
  sudo update-rc.d osspd enable
  ```
