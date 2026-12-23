# Retro games

- [Ansible role](https://github.com/andornaut/ansible-ctrl/tree/main/roles/games)
- Artwork
  - [System images (larger)](https://github.com/ruckage/es-theme-snes-mini/tree/master/art/icons_usa)
  - [System images (smaller)](https://github.com/Vidnez/retro-systems-icons-for-GarlicOS/tree/master/system)
  - [Thumbnails](https://thumbnails.libretro.com/)
- [Backup & Restore Android Retro Handhelds! (Video)](https://www.youtube.com/watch?app=desktop&v=EZhlyGXCSF0)
- [BIOS (GitHub)](https://github.com/Abdess/retrobios)
- [BIOS (Megathread)](https://r-roms.github.io/Miscellaneous/bios-sets)
- [Homebrew games list](https://github.com/Jetup13/Retroid-Pocket-2-Plus-Wiki/wiki/Homebrew)
- [How to create CHD files](https://retropie.org.uk/docs/CHD-files/)
- [MyAbandonware](https://www.myabandonware.com/)
- [No-Intro](https://no-intro.org/)
  - [PropeR 1g1r Collection (2024)](https://archive.org/details/proper1g1r-collection)
  - [The Official No-Intro Convention](<https://datomatic.no-intro.org/stuff/The%20Official%20No-Intro%20Convention%20(20071030).pdf>)
- [Pico-8](https://www.lexaloffle.com/pico-8.php)
- [PortMaster](https://portmaster.games/)
- [RetroAchievements](https://retroachievements.org/)
- [Retro Game Corps](https://retrogamecorps.com/)
  - [Android Emulation Starter Guide](https://retrogamecorps.com/2022/03/13/android-emulation-starter-guide/#RetroArch)
  - [Android Handheld Starter Guide (Video)](https://www.youtube.com/watch?app=desktop&v=I4mqgcDYZFo)
  - [RetroArch Starter Guide](https://retrogamecorps.com/2022/02/28/retroarch-starter-guide/#Options)
- [Retro Game Talk](https://retrogametalk.com/repo/)
- [Retro-Sanctuary](https://retro-sanctuary.com/)
- [ROMhacking.net](https://www.romhacking.net)
  - [ROM hack patcher (online)](https://www.romhacking.net/patch/)
- [Romheaven](https://romheaven.com/roms)
- [TheGamesDB](https://thegamesdb.net)
- [/r/Roms Megathread](https://r-roms.github.io/)
- [/v/'s Recommended Games Wiki](https://vsrecommendedgames.miraheze.org/wiki/Main_Page)
- [Video Game Museum](https://www.video-games-museum.com/en)
- [Vimm's Lair](https://vimm.net/)

## Hardware

### Anbernic RG35XX+

- [Anbernic official store](https://anbernic.com/)
- [Joystick removal mod](https://makerworld.com/en/models/658135#profileId-585228)
- [Mr.Shield Screen Protector](https://www.aliexpress.us/item/1005007478485479.html?gatewayAdapt=4itemAdapt)
- Custom firmware (CFW):
  - [GarlicOS on GitHub](https://github.com/GarlicOS/buildroot)
    - [GarlicOS 2.0 (Public Alpha) announcement](https://www.patreon.com/posts/92690050)
    - [patreon.com/blackseraph](https://www.patreon.com/cw/blackseraph) - Lead developer of GarlicOS
  - [Knulli](https://knulli.org/)

#### MinUI

- [MinUI](https://github.com/shauninman/MinUI)
  - [MinUI Paks](https://github.com/shauninman/MinUI/blob/main/PAKS.md)

1. Download the "base" and "extras" zip files from [the latest MinUI release](https://github.com/shauninman/MinUI/releases). eg.
   MinUI-20240106b-4-base.zip and MinUI-20240106b-4-extras.zip
1. Unzip the base zip file, and then:
   1. Copy rg35xx/dmenu.bin to the root of one of the unlabelled partitions (I'm not sure which one, but there are only a couple and the file is small anyway) of the stock Anbernic sdcard in the TF1 port
   1. Copy Bios/ MinUI.zip and Roms/ to the root of the sdcard in the TF2 port
1. Unzip the extras zip file, and then:
   1. Delete all sub-folders of Emus/ and Tools/ _except_ rg35xxplus/
   1. Delete all sub-folders of Emus/rg35xxplus/ _except_ GG.pak/ and PCE.pak/
   1. Delete all sub-folders of Bios/ _except_ GG/
   1. Copy Bios/ Emus/ and Tools/ folders to the root of the sdcard in the TF2 port
1. Copy additional BIOS and Roms files to the system-specific sub-folders of the Bios/ and Roms/ folders on the sdcard in the TF2 port

##### Notes

- MinUI maps Roms to Bios' to Emus by the system abbreviation, which is included in parenthesis in sub-folders of the Roms/ folder. eg. `Roms/Sega Game Gear (GG)/` maps to `Bios/GG` and to `Emus/rg35xxplus/GG.pak`
- MinUI cannot unzip 7z files, so prefer uncompressed Roms or zip files

#### Mustard OS / muOS

- [muOS](https://muos.dev/)
  - [Help (Documentation)](https://muos.dev/docs/support)
  - Pico-8
  - [PortMaster](https://muos.dev/installation/portmaster)
- [muOS Artwork](https://github.com/antiKk/muOS-Artwork)
- [muOS Discord](https://discord.gg/muos)
- [muOS GitHub](https://github.com/MustardOS/)
  - [antiKk's Overlays](https://github.com/antiKk/muOS-Overlays)
  - [mugwomp93's Overlays](https://github.com/mugwomp93/muOS_Customization)
  - [Themes](https://github.com/MustardOS/theme)

| Category         | Path                              |
| ---------------- | --------------------------------- |
| Retroarch config | `/MUOS/info/config/retroarch.cfg` |
| ROMs             | `/ROMS/`                          |
| Saves            | `/MUOS/save/file/`                |
| Save states      | `/MUOS/save/state/`               |

##### Keyboard shortcuts

| Key               | Description                  |
| ----------------- | ---------------------------- |
| L1 L2 R1 R2 Power | Reboot                       |
| Menu Start        | Exit                         |
| Menu X            | Toggle RetroArch menu        |
| Menu Y            | Toggle FPS                   |
| Menu L1           | Slow motion                  |
| Menu L2           | Save state                   |
| Menu R1           | Fast forward                 |
| Menu R2           | Load last state              |
| Menu Vol Up/Down  | Increase/Decrease brightness |
| Menu L1           | Exit DraStic                 |

### Analogue Pocket

- [Analogue.co](https://www.analogue.co/)
  - [Manual](https://assets.analogue.co/pdf/f48dbccc2a7c529e3ef677db3b4ab9d8/Analogue+Pocket+User+Manual+v1.2.pdf)
- [openFPGA Cores Inventory](https://openfpga-cores-inventory.github.io/analogue-pocket/)
- [Pocket Sync](https://github.com/neil-morrison44/pocket-sync) - GUI tool to update openFPGA cores, and manage save states, save files, and screenshots
- [Analogue Pocket Updater Utility](https://github.com/mattpannella/pupdate) - CLI tool to update openFPGA cores and firmware

### Miyoo Mini+

- [Miyoo official store on AliExpress](https://miyoo.aliexpress.com/store/1101949807?shopId=1101949807)
- [Pico-8 wrapper](https://github.com/XK9274/pico-8-wrapper-miyoo)
- [Ports Collection](https://github.com/OnionUI/Ports-Collection)
- [/r/MiyooMini](https://www.reddit.com/r/MiyooMini/)
- Custom firmware (CFW):
  - [Allium](https://github.com/goweiwen/Allium)
  - [MinUI](https://github.com/shauninman/MinUI)

#### OnionOS

- [OnionOS](https://github.com/OnionUI/Onion)
  - [OnionOS emulators](https://onionui.github.io/docs/emulators)
  - [OnionOS ports collection](https://onionui.github.io/docs/ports)

##### Boxart

Add boxart or screenshots to `/mnt/SDCARD/Roms/<Emulator>/Imgs/` eg. `/mnt/SDCARD/Roms/GBA/Imgs`

##### Enable FTP server

- [/r/MiyooMini](https://www.reddit.com/r/MiyooMini/comments/11uzlrw/fyi_you_can_enable_ftp_on_the_miyoo_mini_to_copy/)

1. Navigate to: Apps > Package Manager > Apps
1. Install the "Terminal" app
1. Navigate to: Apps > Terminal
1. Use the on-screen keyboard to enter `tcpsvd -vE 0.0.0.0 21 ftpd -w /`, then hit `enter`

##### RetroArch Core BIOS files

1. Find the names of recommended BIOS' for each of your emulators from the [Onion Wiki](https://onionui.github.io/docs/emulators/consoles)
1. Download the [BIOS files](https://github.com/Abdess/retrobios)
1. Add bios files to [`/mnt/SDCARD/BIOS`](https://onionui.github.io/docs/emulators#bios-files) on the Miyoo Mini+
1. Navigate to Apps > RetroArch > Load Core
1. Select a Core to test
1. Navigate to Apps > RetroArch -> Information > Core Information
1. Confirm that the BIOS files that you added are listed as "present"

### Retroid Pocket Flip 2

- [DIY Screen Replacement! (Video)](https://www.youtube.com/live/LiaTAjsIKEs)
- [Obtainium-Emulation-Pack](https://github.com/RJNY/Obtainium-Emulation-Pack)
- [(Unofficial) stock firmware](https://github.com/TheGammaSqueeze/Retroid_Pocket_Stock_Firmware)

#### Setup

1. Follow these guides:

- [Android Emulation Starter Guide](https://retrogamecorps.com/2022/03/13/android-emulation-starter-guide/#RetroArch)
- [Android Handheld Starter Guide (Video)](https://www.youtube.com/watch?app=desktop&v=I4mqgcDYZFo)
- [RetroArch Starter Guide](https://retrogamecorps.com/2022/02/28/retroarch-starter-guide/#Options)

1. Copy [these custom-systems XMLs](https://github.com/GlazedBelmont/es-de-android-custom-systems) to `/mnt/sdcard/ES-DE/custom_systems/`
2. Create these folders on the removable sdcard (e.g.: `/storage/78DC-BF74/`):

```text
AZAHAR
BIOS
DOLPHIN
ES-DE
└──downloaded_media
NETHERSX2
RETROARCH
├──saves
└──states
ROMS
```

1. In ES-DE, configure the new location for "downloaded_media" in Menu>Other settings>Game media directory
2. In Retroarch, configure the new locations for saves and states in Settings>Directory
3. Point Azahar, Dolphin, ARMSX2, and NetherSX2 apps to the new locations for their configurations

#### RetroArch on stock Android

| Category           | Path                                                                                                                                                                                                                              |
| ------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| retroarch.cfg      | `/storage/emulated/0/Android/data/com.retroarch.aarch64/files/retroarch.cfg` (or `/storage/emulated/0/RetroArch/` if RetroArch is granted all-files access)                                                                       |
| Per-core overrides | `<config dir>/config/<library_name>/<library_name>.cfg` and `.opt`                                                                                                                                                                |
| Cores              | in-app Core Updater, or the Android buildbot: `https://buildbot.libretro.com/nightly/android/latest/arm64-v8a/<core>_libretro_android.so.zip` (ABI `arm64-v8a` for the Snapdragon 865, not the kernel `aarch64` the desktop uses) |
| Core `.info` set   | `https://buildbot.libretro.com/assets/frontend/info.zip`                                                                                                                                                                          |

The saves, states, playlists, thumbnails, shader and system (BIOS) directories are all relocatable to the
removable sdcard via Settings>Directory; the folder layout above puts them under `RETROARCH/`. Cores
are the exception: the sdcard and emulated storage are mounted `noexec`, so RetroArch cannot `dlopen`
a core `.so` from either the sdcard or the app files dir. Only the app-private dir
(`/data/user/0/com.retroarch.aarch64/cores`) is exec-capable, and it is where the in-app Core Updater
installs, so leave `libretro_directory` at that default and install cores through Online Updater > Core
Downloader.

Shaders default to an app-private dir too (`/data/user/0/<package>/shaders`, which `adb` cannot write),
but `noexec` does not apply to them: they are text and PNGs, not loadable objects. Point
`video_shader_dir` at the sdcard and they can be pushed like any other tree.

#### Sync the desktop config to the Flip 2

The [games role](https://github.com/andornaut/ansible-ctrl/tree/main/roles/games)'s
[files/retroid/](https://github.com/andornaut/ansible-ctrl/tree/main/roles/games/files/retroid)
mirrors the same managed RetroArch config (settings, per-core overrides/options, generated playlists,
cores, BIOS, shaders, thumbnails) onto the Flip 2 over `adb`, applying the Android divergences from the
[Cores](#cores) table (ARM cores, GLideN64 HLE for N64, YabaSanshiro for Saturn, standalone Dolphin
and ARMSX2 for GameCube and PS2) and the vulkan driver that
[CRT Geom Deluxe](#crt-geom-deluxe-on-the-flip-2) requires. Run it by hand from a host that mounts the
ROM library:

```bash
roles/games/files/retroid/sync.py --library-dir /path/to/rom-library --dry-run   # preview
roles/games/files/retroid/sync.py --library-dir /path/to/rom-library             # sync
```

Close RetroArch on the device first (it rewrites `retroarch.cfg` on exit). Two device-specific values
have to be filled in once (the core `library_name`s and the pad's physical rewind/fast-forward
indices); the tooling's `README.md` gives the `adb` commands that read them.

#### Standalone emulator settings (stock Android)

GameCube and PS2 run in standalone apps, launched from ES-DE, not as libretro playlist entries.

##### GameCube: Dolphin

Config is plain `.ini` in accessible storage (`adb`-writable), under
`/storage/emulated/0/Android/data/org.dolphinemu.dolphinemu/files/Config/` (`Dolphin.ini`, `GFX.ini`).

| Setting                          | Value                                                                                  |
| -------------------------------- | -------------------------------------------------------------------------------------- |
| Graphics backend                 | Vulkan (Adreno 650)                                                                    |
| Internal resolution              | 2x (1280x1056); 3x is crisper but a few demanding titles dip (Rogue Leader, F-Zero GX) |
| Backend multithreading           | on                                                                                     |
| Wait for shaders before starting | on (avoids first-run stutter)                                                          |
| Color correction                 | on                                                                                     |
| ISO path                         | sdcard `ROMS/gc`, recursive                                                            |

##### PS2: ARMSX2

[ARMSX2](https://github.com/ARMSX2/ARMSX2) is PCSX2 with an ARM64 recompiler, GPL-3 and under active
development, where AetherSX2 and its NetherSX2 forks are a closed 2022 tree that nobody maintains. Install
the sideloaded GitHub build (`com.armsx2`) from the
[Obtainium Emulation Pack](https://github.com/RJNY/Obtainium-Emulation-Pack); the Play build is a separate
package (`come.nanodata.armsx2`), scoped-storage only, with no in-app updater. Stable releases carry one APK
per SDK level: the Flip 2 is Android 13, so `-a13-armv8.2-sdk33`.

The first-run wizard asks for a data location (memory cards, save states, config, covers) and a BIOS folder:
point the latter at the sdcard `BIOS/pcsx2/bios/` set the sync already pushes, and ARMSX2 validates each dump
and copies it into its own data location, so that folder is only an import source. Use the 4MB `SCPH-*` /
`ps2-0200*` dumps, not the 512KB PS1 `scph*` ones. Set the renderer to Vulkan. A custom Adreno driver can be
loaded in-app, which is the one thing NetherSX2 needed a separate Turnip build for.

ES-DE launches it via the `ARMSX2 (Standalone)` label, a `VIEW` intent with the ROM as a content URI.
Both halves of that have to be in the installed
[custom-systems](https://github.com/GlazedBelmont/es-de-android-custom-systems), whose `ps2` block replaces
ES-DE's bundled one: the label in `es_systems.xml`, and an `ARMSX2` entry in `es_find_rules.xml` naming
`com.armsx2/.MainActivity`. ES-DE 3.4.1's bundled rule lists only the Play package (`come.nanodata.armsx2`,
activity `kr.co.iefriends.pcsx2.MainActivity`), so the sideloaded build is not found without that entry.

The custom find rules are parsed before the bundled ones and a repeated emulator name is then skipped, so a
custom entry overrides the bundled one outright: whatever the bundled rule listed has to be repeated in it or
it is lost. `sync.py` sets the `<alternativeEmulator>` but manages neither the custom_systems nor the app's own
settings.

NetherSX2-Turnip (`xyz.aethersx2.tturnip`, the 4248 "patch" build; "Classic" 3668 is the same package with the
older AetherSX2 UI, so swapping keeps the data) stays installed as the fallback, its BIOS in
`/storage/emulated/0/Android/data/xyz.aethersx2.tturnip/files/bios/`. Nothing crosses between the two, saves
and memory cards included. Its label is `NetherSX2-Turnip (Standalone)` (`AetherSX2-Turnip (Standalone)` in
older custom_systems copies), and in those older copies its find rule points at the `xyz.aethersx2.custom`
fork and has to be repointed to `xyz.aethersx2.tturnip/xyz.aethersx2.android.EmulationActivity`.

### Xbox Series

- [gamr13.github.io](https://gamr13.github.io/)
- [Discord - Xbox Emulation Hub](https://discord.com/channels/1007582798598647889/1007590400220991549)
- [Install guide video (YouTube)](https://www.youtube.com/watch?v=boHTJj8rDe0)
- [Install guide video (YouTube)](https://www.youtube.com/watch?v=dV9GyKicrAg) (older)

#### USB disk drive permissions

From a Windows 10 computer or VM:

1. Format the USB disk drive as GPT and NTFS
1. From "File Explorer": right-click on the drive, then click "Properties"
1. Select the "Security" tab, click "Advanced", then click "Change permissions"
1. Click the "Select a principal" link next to the "Principal" label
1. Click "Advanced", then click "Find Now"
1. Double-click on "ALL APPLICATION PACKAGES"
1. Tick the "Full control" checkbox, then click "OK"
1. Tick the "Replace all child object permission ..." checkbox, then click "OK"

This will produce an error about not being able to change permissions on the "System Volume Information" folder, click "Continue" to move forward.

#### Disable Kiosk Mode

```bash
configFile=~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
sed -i 's/\(kiosk_mode_enable\s*=\).*/\1 "false"/g' ${configFile}
```

#### Fix "Failed to load content" error

- Try deleting and recreating the Playlist
- Try using unzipped (uncompressed) ROM files

## EmulationStation (ES-DE)

- [ES Applauncher](https://github.com/schattenphoenix/es_applauncher)
- [ES-DE](https://es-de.org/)
- [es-de-android-custom-systems](https://github.com/GlazedBelmont/es-de-android-custom-systems)
- [ES-DE Android Apps](https://github.com/BinaryQuantumSoul/esde_android_apps)
  - [Android FAQ](https://gitlab.com/es-de/emulationstation-de/-/blob/master/FAQ-ANDROID.md?ref_type=heads#every-time-i-reboot-my-device-es-de-is-starting-the-onboarding-process-why-is-this-happening)
- [ES-DE on Android Guide: My Favorite Launcher! (Video)](https://www.youtube.com/watch?v=X-bVwlMwobE)

## RetroArch

- [Keyboard bindings for Menus/UI](https://docs.libretro.com/guides/input-and-controls/#menu-controls)
- [Libretro](https://www.libretro.com/)
  - [Docs](https://docs.libretro.com/)
- [RetroArch on Flathub](https://flathub.org/apps/org.libretro.RetroArch)
- [RGC: RetroArch Starter Guide](https://retrogamecorps.com/2022/02/28/retroarch-starter-guide/)
- [RGC: Shaders and Overlays on Retro Handhelds](https://retrogamecorps.com/2024/09/01/guide-shaders-and-overlays-on-retro-handhelds/)
  - [RGC Overlay Pack](https://github.com/retrogamecorps/RGC-Overlay-Pack/releases)
- [/r/RetroArch](https://www.reddit.com/r/RetroArch/)

### Ansible

On the desktops, RetroArch is managed by the `retroarch` tag of the
[games role](https://github.com/andornaut/ansible-ctrl/tree/main/roles/games): the libretro cores, the
BIOS set, a curated subset of `retroarch.cfg`'s keys, the per-core overrides and core options, and the
playlists. Everything below that describes a setting is enforced there rather than clicked through the UI.
The role owns only the keys it names, so a setting changed in the app still persists; the managed ones snap
back on the next run.

```bash
ansible-playbook --ask-become-pass games.yml --tags retroarch
```

The same managed config can be mirrored onto the Retroid Pocket Flip 2 over `adb`; see
[Sync the desktop config to the Flip 2](#sync-the-desktop-config-to-the-flip-2).

**Close RetroArch first.** It rewrites the whole of `retroarch.cfg` when it exits
(`config_save_on_exit`), so a running instance overwrites whatever the play just enforced.

**Playlists are generated from the ROM library, not scanned.** RetroArch's in-app content scanner needs
a display and has to be driven by hand on every host, and the resulting core association only ever lives
inside each scanned `.lpl`. The role walks the library instead and writes each playlist from a
directory-to-core table (`games_retroarch_systems`), so adding a ROM means re-running the tag. The core
association is therefore the Desktop column of the table below, in one reviewable place.

RetroArch only reads the library, and writes everything (playlists, saves, states, `system/`, cache)
under `~/.var/app/org.libretro.RetroArch/config/retroarch`, so a host can mount the library read-only.

**Cores come from the buildbot, not the in-app Core Updater.** Libretro cores are packaged for neither apt
nor flatpak, and the in-app updater is one manual download per core per host. They are the same artifacts:
`https://buildbot.libretro.com/nightly/linux/<arch>/latest/<core>_libretro.so.zip`, where `<arch>` is the
_kernel_ name (`x86_64`, `aarch64`), not the Debian one. The buildbot rebuilds every core nightly, so pull a
core once and leave it: re-downloading on a schedule swaps a working core for an untested nightly. Delete a
core's `.so` to force a fresh build.

**The BIOS set has to be local.** Cores treat the system directory as writable scratch space (Dolphin keeps
its `Sys` tree there, PPSSPP its own state), so it cannot be an alias for a read-only network mount: copy
the BIOS in, rather than pointing `system_directory` at the library. Copy it with `rsync`, which compares
size and mtime; a checksumming copy reads the whole ~600MB set back across the network on every run. Do not
`--delete` on that copy, or it takes the cores' own state with it.

### Multi-disc games

How a multi-disc game is laid out on disk is decided by one thing: whether the system's RetroArch
core reads an `.m3u` playlist to swap discs. A core that does gets a hidden folder plus a
one-line-per-disc `.m3u`, so only the `.m3u` shows in the playlist and the swap is automatic. A core
that does not gets a visible folder and no `.m3u`, because a hidden folder would leave nothing to
launch. Every disc of a game uses the same container format (all `.chd`, or all `.rvz` on GameCube);
never mix formats within one game.

| System                             | Core            | Multi-disc layout                                            |
| ---------------------------------- | --------------- | ------------------------------------------------------------ |
| Sony - PlayStation                 | Beetle PSX HW   | hidden `.Game/` dir + `.m3u`, `.chd`                         |
| Sony - PlayStation 2               | LRPS2           | hidden `.Game/` dir + `.m3u`, `.chd`                         |
| Sega - Saturn                      | Beetle Saturn   | hidden `.Game/` dir + `.m3u`, `.chd`                         |
| Sega - Dreamcast                   | Flycast         | hidden `.Game/` dir + `.m3u`, `.chd`                         |
| Sega - Mega-CD - Sega CD           | Genesis Plus GX | hidden `.Game/` dir + `.m3u`, `.chd`                         |
| NEC - PC Engine CD - TurboGrafx-CD | Beetle PCE      | hidden `.Game/` dir + `.m3u`, `.chd`                         |
| SNK - Neo Geo CD                   | NeoCD           | single-disc only; no `.m3u` (neocd does not list it), `.chd` |
| SNK - Neo Geo                      | FinalBurn Neo   | not disc-based; one `.zip` romset per game                   |
| The 3DO Company - 3DO              | Opera           | visible `Game/` dir, no `.m3u`, `.chd`                       |
| Nintendo - GameCube                | Dolphin         | visible `Game/` dir, no `.m3u`, `.rvz`                       |
| Sony - PlayStation Portable        | PPSSPP          | **cannot swap**: one root `.chd` per disc, loaded separately |
| Cartridge systems                  | (various)       | single file, no multi-disc                                   |

The `.m3u` lists each disc with a path relative to itself, pointing into the hidden `.Game/`
subdirectory.

#### PSP is the one system with no working multi-disc layout

**PPSSPP does not read `.m3u`, and this cannot be fixed from the frontend.** Its
`supported_extensions` are `elf|iso|cso|prx|pbp|chd`, and it sets `need_fullpath`, so RetroArch hands
the core the `.m3u` _path_ rather than expanding the playlist itself. The core's loader has no m3u
parser and rejects it:

```json
[INFO]  [Content] Content loading skipped. Implementation will load it on its own.
[INFO]  [RCHEEVOS] Extracted ... (Disc 1).iso from playlist     <- RetroAchievements' own m3u parser
[ERROR] [LOADER] CPU_Init didn't recognize file.                <- the core refusing the m3u
```

The RetroAchievements line is the trap: it parses the m3u itself, so a log skimmed for "m3u" reads
like success while the core loaded nothing.

Adding `m3u` to the PSP row of `games_retroarch_systems` **would not fail the run**: the generator's
`validate_system` unions the core's `.info` extensions, and RetroArch does not filter content given as
an explicit path (the same reason Virtual Jaguar plays `.rom`). It would emit a playlist entry that
launches to an error. So the only layout that works is **one root disc image per disc**, swapped by
loading the other playlist entry.

PSP images are stored as `.chd`, which is in the core's `supported_extensions` above and about half
the size of the `.iso` it is made from (`chdman createdvd`). `chdman` refuses an image whose size is
not a whole number of 2048-byte sectors: that means the file is a raw dump carrying per-sector ECC
and subchannel (typically 2448 bytes per sector) rather than a plain ISO, so the fix is a properly
formed dump, never padding or truncating it into alignment.

This library therefore does not carry multi-disc PSP titles: manually loading a second entry
mid-playthrough is a worse experience than the game is worth, so a 2-UMD title is skipped and the gap
filled from another system where possible. Note the libretro thumbnail repo _does_ publish per-disc
art plus a base (m3u-labelled) entry for such titles, e.g.
`Legend of Heroes - Trails in the Sky - Second Chapter (Europe) (PSN) (Disc 1|2).png`, and that base
entry is for frontends whose PSP core can swap, and is not evidence that this one can.

### Cache directory

1. Navigate to Settings -> Directories
1. Configure a "Cache" directory
1. Save the configuration, and restart RetroArch

This may fix a copy/load error when running games with Nintendo GameCube/Dolphin.
This may also prevent temporary files from littering the content directories,
which may occur if RetroArch crashes before it is able to clean up.

### Cores

- Emulation General Wiki
- [Retro Game Corps - Recommended RetroArch classic cores](https://retrogamecorps.com/2022/03/13/android-emulation-starter-guide/#RetroArch)

| Platform                                                   | Desktop core (x64)                                                                                                                                                                       | Retroid Pocket Flip 2 (Android)                                                                                                                     |
| ---------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| Arcade                                                     | [FinalBurn Neo](https://docs.libretro.com/library/fbneo/)                                                                                                                                | [FinalBurn Neo](https://docs.libretro.com/library/fbneo/)                                                                                           |
| Atari - 2600                                               | [Stella](https://docs.libretro.com/library/stella/)                                                                                                                                      | [Stella](https://docs.libretro.com/library/stella/)                                                                                                 |
| Atari - 7800                                               | [ProSystem](https://docs.libretro.com/library/prosystem/)                                                                                                                                | [ProSystem](https://docs.libretro.com/library/prosystem/)                                                                                           |
| Atari - Jaguar                                             | [Virtual Jaguar](https://docs.libretro.com/library/virtual_jaguar/)                                                                                                                      | [Virtual Jaguar](https://docs.libretro.com/library/virtual_jaguar/)                                                                                 |
| Atari - Lynx                                               | [Beetle Lynx](https://docs.libretro.com/library/beetle_lynx/)                                                                                                                            | [Beetle Lynx](https://docs.libretro.com/library/beetle_lynx/)                                                                                       |
| NEC - PC Engine - TurboGrafx 16 (PCE)                      | Beetle PCE                                                                                                                                                                               | Beetle PCE                                                                                                                                          |
| NEC - PC Engine CD - TurboGrafx-CD (PCECD)                 | Beetle PCE                                                                                                                                                                               | Beetle PCE                                                                                                                                          |
| Nintendo - Game Boy (GB)                                   | [Gambatte](https://docs.libretro.com/library/gambatte/)                                                                                                                                  | [Gambatte](https://docs.libretro.com/library/gambatte/)                                                                                             |
| Nintendo - Game Boy Advance (GBA)                          | [mGBA](https://docs.libretro.com/library/mgba/)                                                                                                                                          | [mGBA](https://docs.libretro.com/library/mgba/)                                                                                                     |
| Nintendo - Game Boy Color (GBC)                            | [Gambatte](https://docs.libretro.com/library/gambatte/)                                                                                                                                  | [Gambatte](https://docs.libretro.com/library/gambatte/)                                                                                             |
| Nintendo - GameCube (GCN)                                  | [Dolphin](https://docs.libretro.com/library/dolphin/)                                                                                                                                    | [Dolphin](https://dolphin-emu.org/) (Standalone: the libretro core crashes on load on Android)                                                      |
| Nintendo - Nintendo 3DS (3DS)                              | [Azahar](https://github.com/azahar-emu/azahar)                                                                                                                                           | [Azahar](https://github.com/azahar-emu/azahar)                                                                                                      |
| Nintendo - Nintendo 64 (N64)                               | [Mupen64Plus-Next](https://docs.libretro.com/library/mupen64plus/) + [ParaLLEl-RDP/RSP](https://github.com/Themaister/parallel-rdp) (Vulkan)                                             | [Mupen64Plus-Next](https://docs.libretro.com/library/mupen64plus/) + GLideN64 (HLE)                                                                 |
| Nintendo - Nintendo DS (NDS)                               | [melonDS DS](https://docs.libretro.com/library/melonds_ds/)                                                                                                                              | [melonDS DS](https://docs.libretro.com/library/melonds_ds/)                                                                                         |
| Nintendo - Nintendo Entertainment System (FC, NES)         | [Mesen](https://docs.libretro.com/library/mesen/)                                                                                                                                        | [Mesen](https://docs.libretro.com/library/mesen/)                                                                                                   |
| Nintendo - Super Nintendo Entertainment System (SFC, SNES) | [Snes9x](https://docs.libretro.com/library/snes9x/)                                                                                                                                      | [Snes9x](https://docs.libretro.com/library/snes9x/)                                                                                                 |
| Pico-8                                                     | [Retro8](https://github.com/Jakz/retro8)                                                                                                                                                 |                                                                                                                                                     |
| Sega - 32X                                                 | [PicoDrive](https://docs.libretro.com/library/picodrive/)                                                                                                                                | [PicoDrive](https://docs.libretro.com/library/picodrive/)                                                                                           |
| Sega - Dreamcast (DC)                                      | [Flycast](https://docs.libretro.com/library/flycast/)                                                                                                                                    | [Flycast](https://docs.libretro.com/library/flycast/)                                                                                               |
| Sega - Game Gear (GG)                                      | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/)                                                                                                                    | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/)                                                                               |
| Sega - Master System - Mark III (MS)                       | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/)                                                                                                                    | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/)                                                                               |
| Sega - Mega-CD - Sega CD                                   | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/) ([PicoDrive](https://docs.libretro.com/library/picodrive/) for `Night Trap (USA) (Sega CD 32X) (RE-1)`, see below) | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/)                                                                               |
| Sega - Mega Drive - Genesis (MD)                           | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/)                                                                                                                    | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/)                                                                               |
| Sega - Saturn (SS)                                         | [Beetle Saturn](https://docs.libretro.com/library/beetle_saturn/)                                                                                                                        | [YabaSanshiro](https://docs.libretro.com/library/yabasanshiro/)                                                                                     |
| SNK - Neo Geo                                              | [FinalBurn Neo](https://docs.libretro.com/library/fbneo/)                                                                                                                                | [FinalBurn Neo](https://docs.libretro.com/library/fbneo/)                                                                                           |
| SNK - Neo Geo CD                                           | NeoCD                                                                                                                                                                                    | NeoCD                                                                                                                                               |
| SNK - Neo Geo Pocket Color (NGPC)                          | [Beetle NeoPop](https://docs.libretro.com/library/beetle_neopop/)                                                                                                                        | [Beetle NeoPop](https://docs.libretro.com/library/beetle_neopop/)                                                                                   |
| Sony - PlayStation (PSX)                                   | [Beetle PSX HW](https://docs.libretro.com/library/beetle_psx_hw/) ([Beetle PSX](https://docs.libretro.com/library/beetle_psx/) on Xbox Series)                                           | [Beetle PSX HW](https://docs.libretro.com/library/beetle_psx_hw/)                                                                                   |
| Sony - PlayStation 2 (PS2)                                 | [PCSX2](https://docs.libretro.com/library/pcsx2/)                                                                                                                                        | [ARMSX2](https://github.com/ARMSX2/ARMSX2) (Standalone), with [NetherSX2-Turnip](https://github.com/nckstwrt/NetherSX2-Turnip) kept as the fallback |
| Sony - PlayStation Portable (PSP)                          | [PPSSPP](https://docs.libretro.com/library/ppsspp/)                                                                                                                                      | [PPSSPP](https://docs.libretro.com/library/ppsspp/)                                                                                                 |
| The 3DO Company - 3DO                                      | [Opera](https://docs.libretro.com/library/opera/)                                                                                                                                        | [Opera](https://docs.libretro.com/library/opera/)                                                                                                   |

#### Desktop vs. Flip 2: why they differ where they do

The desktop column is accuracy-first: the hardware can afford a cycle-accurate core, so it runs one. The Flip 2
is a **Snapdragon 865** (2020 flagship, ~55% of an 8 Gen 2's single-core score, and single-core is what every one
of these cores is bound by), so it cannot, and three rows diverge. Everywhere else the accuracy core is free and
both run the same one.

| Platform | Diverges because                                                                                                                                                                                                                           |
| -------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Saturn   | Beetle Saturn has **no dynamic recompiler**: it interprets both SH-2s. A Snapdragon 855+ cannot hold full speed on it. Not a close call.                                                                                                   |
| N64      | ParaLLEl-RDP is a Vulkan compute renderer needing `VK_KHR_8bit_storage`, which **no Adreno driver exposes**. Reported at ~1fps even on a Snapdragon 8 Elite. A hard blocker, not a performance question: the Flip 2 stays on GLideN64 HLE. |
| PS2      | LRPS2 is x86_64-only; its recompiler has no ARM target and no Android build exists. ARMSX2 ships an ARM64 recompiler, but its libretro core is built for Linux arm64 only, so PS2 stays a standalone app here.                             |

#### One game runs on a core other than its system's

A system's core covers every game in its directory, with one exception, expressed as a `game_cores`
entry in `games_retroarch_systems` rather than by moving the file:

| Game                                    | Directory                | Core      | Why                                                                                                                                                                                         |
| --------------------------------------- | ------------------------ | --------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Night Trap (USA) (Sega CD 32X) (RE-1)` | Sega - Mega-CD - Sega CD | PicoDrive | The 1994 re-release is a Sega CD disc that also requires the 32X, which it uses to widen the video window and deepen the palette. Genesis Plus GX does not emulate the 32X; PicoDrive does. |

It stays in the Sega CD directory because Redump and libretro both catalogue it there, and that is
where its art resolves: the 32X thumbnail repository publishes no Night Trap at all. Only the
playlist entry's `core_path` differs, so the label, playlist and thumbnails are unaffected. The
generator hard-fails when a `game_cores` entry names a label no file matches, so renaming the game
means updating the entry. It is unrelated to `games_retroarch_core_overrides`, which holds per-core
RetroArch settings rather than core choice.

Two shared rows come with conditions rather than a clean yes. **Beetle PSX HW** runs on the Flip 2 but is a pure
interpreter with no dynarec, so it costs battery: keep internal resolution at 2-3x (an 845 collapsed at 4x) and
run-ahead off, and set the core's renderer to `hardware_vk` explicitly or it silently falls back to software at
1x. **Mesen** should be fine on an 865 in absolute terms, but libretro's own core info warns it off weak mobile
hardware: check the FPS overlay, and avoid the Bisqwit NTSC filters, which are what actually blow its budget.
Both are worth testing for 10+ minutes, not 60 seconds: the marginal cores pass a short test and fail once the
thermal budget engages.

GameCube is listed as standalone Dolphin on the Flip 2 because the libretro Dolphin core crashes on load on
Android. The libretro core remains usable on the desktop, but standalone Dolphin is ahead of it there too.

**SNES is the one row that goes the other way**: rather than let the desktop take a more accurate core than the
handheld can run, both stay on Snes9x. A bsnes-family core is the more accurate line, but it schedules the SA-1
and SuperFX coprocessors cycle-accurately against the 65816, roughly doubling cost, and that is unverified on an
865 (the failure mode is audio crackle in exactly the games worth being accurate about: Super Mario RPG, Yoshi's
Island). Modern Snes9x is far more accurate than its reputation: the gap is timing edge cases rather than visible
behaviour, and it keeps rewind and MSU-1, which bsnes does not do. One core everywhere is worth more than that
trade.

#### System specific cores

- [ScummVM](https://docs.libretro.com/library/scummvm/)

#### Pico-8

RetroArch cannot run the official (paid) PICO-8 binary: libretro cores are shared libraries
implementing the libretro API, and PICO-8 is a closed-source standalone executable. Retro8 is a
reimplementation, so compatibility is worse than the real runtime and there is no Splore. Prefer the
standalone binary if you own it. On linux/x86_64 the libretro buildbot ships Retro8 but not Fake-08.

Cartridges are `.p8.png`: the game is steganographed into a picture of its own label. RetroArch's
built-in image viewer claims every `.png` **ahead of the core the playlist asks for**, so a cartridge
launches as a static picture of that label instead of the game. Symptoms: the core loads at the PNG's
dimensions (160x205) rather than PICO-8's 128x128, and saves land under `saves/image display/`. Fix:

```ini
# ~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
builtin_imageviewer_enable = "false"
```

#### Neo Geo

The two Neo Geo systems are unrelated as far as RetroArch is concerned, and only one of them is an
arcade library:

| System             | Core  | Content                     | Naming                              |
| ------------------ | ----- | --------------------------- | ----------------------------------- |
| `SNK - Neo Geo`    | fbneo | MVS arcade romsets (`.zip`) | short MAME romset id (`mslug3.zip`) |
| `SNK - Neo Geo CD` | neocd | Redump discs (`.chd`)       | normal Redump titles                |

`SNK - Neo Geo` is the **only** system here whose filenames are not No-Intro/Redump titles, because
fbneo identifies a romset by its arcade id rather than its name. That would leave the playlist reading
`mslug3`, so the [games role](https://github.com/andornaut/ansible-ctrl/tree/main/roles/games) maps
each id to its full title (`files/fbneo-arcade-names.json`, regenerated from libretro-database's FBNeo
DAT by `gen-fbneo-arcade-names.py`) and labels the playlist from the map while the file on disk stays
the romset. Thumbnails are therefore keyed to the **mapped title**, not the filename, and take the
same SMB-safe rewrites as everything else (`Ganryu _ Musashi Ganryuki.png`).

BIOS: the cartridge BIOS is `neogeo.zip`, in the BIOS set's `fbneo/` subdir. Neo Geo CD needs a
_different_ BIOS, in `neocd/`; the fbneo set does not include it. The 1999+ Neo Geo library never came
to CD, which is why both systems exist rather than one.

#### Zipped ROMs and `block_extract`

Most cores never see the archive: RetroArch unpacks a `.zip` and hands over what is inside, which is
why cores that do not list `zip` among their extensions still play zipped ROMs. A core that sets
**`block_extract`** is the exception, and is handed the archive untouched. Two cores here set it, and
they pull in opposite directions:

- **Dolphin** cannot open a zip: a zipped GameCube ROM does not fail politely, it segfaults RetroArch
  (`Failed to load content`). Keep GameCube content as `.iso`/`.rvz`.
- **FinalBurn Neo** _wants_ the zip, and opens it itself. A Neo Geo romset is many chip dumps in one
  archive (`256-c1.c1`, `256-p1.p1`), so it is stored as `.zip` and must never be unpacked or
  repacked. This is why `SNK - Neo Geo/` diverges from the library's No-Intro naming: the filename is
  the short arcade romset id the core looks up (`mslug3.zip`), not a title.

`block_extract` is not in the core's `.info` file. Read it, and the core's real `library_name`, out of
the `.so`:

```python
import ctypes
class Info(ctypes.Structure):
    _fields_ = [("library_name", ctypes.c_char_p), ("library_version", ctypes.c_char_p),
                ("valid_extensions", ctypes.c_char_p), ("need_fullpath", ctypes.c_bool),
                ("block_extract", ctypes.c_bool)]
core = ctypes.CDLL("<cores_dir>/dolphin_libretro.so")
info = Info(); core.retro_get_system_info(ctypes.byref(info))
print(info.library_name.decode(), info.valid_extensions.decode(), info.block_extract)
```

Note that `valid_extensions` from the `.so` is narrower than the `supported_extensions` in the `.info`,
and it is the `.info` that RetroArch goes by. Virtual Jaguar reports only `j64|jag` yet plays this
library's `.rom` files perfectly well: content given as an explicit path is not filtered on extension.

#### Cores rot when the runtime moves

A core downloaded from the buildbot is a binary linked against the flatpak runtime. Upgrade the runtime
and a core can stop resolving its libraries: a 2024 Dolphin failed with `libbz2.so.1.0: cannot open
shared object file`, killing every GameCube title, with no symptom other than "Failed to open libretro
core". Re-downloading the core fixes it. Check from **inside the sandbox**, because the missing library
is missing from the runtime, not the host, and `ldd` on the host will call the core healthy:

```bash
flatpak run --command=ldd org.libretro.RetroArch <core>.so | grep 'not found'
```

### Drivers

| Type       | Linux driver (flatpak)                                               |
| ---------- | -------------------------------------------------------------------- |
| Video      | glcore (per-core `vulkan`: Beetle PSX HW, Flycast, Mupen64Plus-Next) |
| Audio      | pipewire                                                             |
| Microphone | pipewire                                                             |
| Input      | udev                                                                 |
| Controller | udev                                                                 |
| Menu       | ozone                                                                |
| Record     | ffmpeg                                                               |
| MIDI       | alsa                                                                 |
| Camera     | video4linux2                                                         |
| Location   | null                                                                 |

The input driver used to be `x`, which only works under an X11 video context and so breaks on a
Wayland session. `udev` reads `/dev/input` directly and works under both, and it serves the keyboard,
the mouse and the lightgun bindings. Confirm with `retroarch -v`, which logs
`[Input] Found input driver: "udev".`

The audio driver used to be `pulse`. RetroArch has had a native PipeWire driver since 1.20, and its own
description of it is "if the system uses PipeWire, make sure to use this driver instead of, e.g., PulseAudio":
`pulse` reaches the same server through the `pipewire-pulse` shim, which is a buffer and a hop that buy nothing.
The driver is much younger than the pulse one, so `pulse` is the fallback if it ever xruns.

#### Why the global video driver stays glcore

Switching the global driver to `vulkan` looks like the obvious upgrade on a modern GPU and is not. A core asks
the frontend for its preferred renderer and matches it, so a `vulkan` global silently moves **PPSSPP and Dolphin**
onto their Vulkan backends too, which is where their libretro bug reports live (PPSSPP's loses the device on
fast-forward). That needs overrides back to `glcore` for more cores than going the other way needs overrides
forward. slang shaders work on `glcore` and `vulkan` alike, so nothing is lost by staying.

The three cores that do want Vulkan get it per-core, which `driver_switch_enable = "true"` permits:

| Core             | Why vulkan                                                                                                                                                                                                            |
| ---------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Beetle PSX HW    | Its OpenGL renderer leaves "all games" with "graphical glitches and rendering issues of varying severity" per the libretro docs; the Vulkan one is the stable path and is closer to the software renderer's accuracy. |
| Flycast          | Better frame pacing and much faster texture/framebuffer uploads.                                                                                                                                                      |
| Mupen64Plus-Next | ParaLLEl-RDP is Vulkan-only (it needs `VK_EXT_external_memory_host`) and there will never be an OpenGL port.                                                                                                          |

#### Core options are a different file

`config/<library_name>/<library_name>.cfg` holds RetroArch settings overridden for that core.
`config/<library_name>/<library_name>.opt` holds the **core's own** options, which are namespaced by the core and
are not discoverable from `retroarch.cfg`. Read the real keys out of the `.so`, because the libretro docs lag the
cores:

```bash
strings <cores_dir>/genesis_plus_gx_libretro.so | grep '^genesis_plus_gx_'
```

RetroArch writes _every_ option a core exposes into the `.opt` file, so it cannot be templated whole the way a
`.cfg` override can: enforce it key by key or the untouched options get discarded.

| Core             | Option                        | Value            | Why                                                                                                                                                                                                                                                                 |
| ---------------- | ----------------------------- | ---------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Genesis Plus GX  | `genesis_plus_gx_ym2612`      | `nuked (ym2612)` | The default MAME FM synthesis is fast and approximate; Nuked is cycle-accurate, and is why a Mega Drive sounds like the hardware rather than like an emulator.                                                                                                      |
| Genesis Plus GX  | `genesis_plus_gx_ym2413_core` | `nuked`          | Same, for the Master System's FM add-on, which is a separate chip and so a separate option.                                                                                                                                                                         |
| Mupen64Plus-Next | `mupen64plus-rdp-plugin`      | `parallel`       | Low-level emulation of the real RDP, where the default GLideN64 is a high-level reimplementation that guesses at what each game meant. This is what renders the framebuffer effects (Zelda's lens of truth, Mario's paintings) correctly rather than approximately. |
| Mupen64Plus-Next | `mupen64plus-rsp-plugin`      | `parallel`       | The matching RSP.                                                                                                                                                                                                                                                   |

The core only requests a Vulkan context when its `rdp-plugin` option is `parallel`, so the core option and the
`video_driver` override have to be set together or ParaLLEl-RDP silently does not engage.

### Lightgun and menu pointer

The menu pointer (`menu_mouse_enable`, off by default) and the lightgun
(`input_player1_gun_trigger_mbtn = "1"`, offscreen shot on `2`) both read the mouse through the `udev` input
driver, so they need the `/dev/input` access the pad already has. The distro's `70-uaccess.rules` tags
joysticks but not the mouse or keyboard, so out of the box the pad works while the pointer and lightgun are
dead; a `70-retroarch-input.rules` tagging them too fixes it. (`menu_unified_controls` stays off, so the menu
keeps its own arrows/Enter/Backspace.)

**`input_player1_mouse_index` picks the mouse by position, not name.** An idle KVM / virtual-HID that
advertises buttons but emits nothing takes a slot in the enumeration-order list; if it sorts to index 0 (the
default), the cursor still moves (motion is summed across mice) but every click lands on the dead device.
Pinning the index does not help, the order being unstable across launches: drop that device's `ID_INPUT_MOUSE`
in the same udev rule so a real mouse holds index 0.

### Savestates

```ini
# ~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
savestate_auto_index = "true"
savestate_max_keep = "100"
```

RetroArch defaults to one save slot that each save overwrites; auto-index takes the next slot and keeps the
last 100, so a misfire cannot clobber an earlier save. Saves and states sort into per-core dirs
(`saves/<library_name>/`, `states/<library_name>/`), so a core swap orphans them: states never migrate (a
dump of the old core's internal state), and battery saves move only within an emulator family (Mednafen's
`.srm` between its cores, but DeSmuME's `.dsv` is not a melonDS `.sav`).

### Rewind

From [Retro Game Corps](https://retrogamecorps.com/2022/02/28/retroarch-starter-guide/):

> For the Rewind function to work, you will need to go into Settings > Frame Throttle > Rewind > ON. **This is not something I would recommend turning on as a global configuration**, because some systems (like Saturn or PS1) will be very slow with it on, and some (like PSP) may outright crash.

That advice is written for a handheld. On a desktop, rewind is worth having on globally, and the cost the guide is
warning about is mostly `rewind_buffer_size` (see below), which is a setting rather than a limit.

#### Bind it three ways

The right stick is the nicest binding, but it is not available on the dual-analog consoles (PlayStation, GameCube,
PS2), where it is the camera or C-stick: left bound to fast-forward, looking right runs the game at 3x. So bind an
alternative as well.

**`input_*_btn` and `input_*_axis` are physical device indices, not RetroPad IDs.** This is the trap. The physical
indices differ per controller model, so there is no value that is correct everywhere: on an Xbox Series X pad the
right stick's Y axis is 4 and L3/R3 are 9/10, on an Xbox One BT the axis is 3, and on an 8BitDo Ultimate the
buttons are 13/14. Guessing does not produce a near-miss, it produces a _different button_: the RetroPad IDs
(`2` for the stick, `14`/`15` for L3/R3) mean axis 2 on an Xbox pad, which is the **left trigger**, so pulling L2
fast-forwards the game, and two buttons that do not exist.

Read the real numbers out of RetroArch's own autoconfig profile for the pad, which is the authority the frontend
itself uses:

```bash
flatpak run --command=grep org.libretro.RetroArch -E '^input_(r_y_minus_axis|r_y_plus_axis|l3_btn|r3_btn)' \
  "/app/share/libretro/autoconfig/udev/Microsoft_X-Box_Series_XS_pad.cfg"
```

```ini
# ~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
# Xbox Series X. Check the autoconfig profile above for any other pad.
input_rewind_axis = "-4"             # right stick up
input_hold_fast_forward_axis = "+4"  # right stick down
input_rewind_btn = "9"               # L3
input_hold_fast_forward_btn = "10"   # R3
input_rewind = "r"                   # keyboard: the one binding no core takes away
input_hold_fast_forward = "l"
```

No console here has clickable sticks, so L3/R3 are free on all of them except the PS2, whose games do use them.

Do **not** reach for a Hotkey-Enable combo (Select+L and the like) to solve this: `input_enable_hotkey_btn` gates
_every_ hotkey, so binding it means holding Select to use the right stick too.

#### Rewind buffer size

This, not the CPU, is what decides how far back you can go. The ring buffer holds deltas between consecutive
savestates, so a core with a big state fills it quickly. RetroArch's default is 20MB, sized for a handheld; on a
desktop there is no reason not to buy the window:

```ini
rewind_buffer_size = "268435456"   # 256MB
rewind_granularity = "1"
```

#### Only enable rewind for certain cores

"Rewind" functionality is not supported by all cores, and may cause problems with some cores that nominally support it.

Whether a core can rewind at all is decided by the `savestate_features` field of its `.info` file: RetroArch refuses rewind for a `basic` core, permits it for `serialized`, and permits rewind plus runahead for `deterministic`. Read it rather than the per-core "Rewind" row on docs.libretro.com, which is stale for several cores (Dolphin and Opera both claim support they do not have):

```bash
grep savestate_features ~/.local/share/flatpak/app/org.libretro.RetroArch/current/active/files/share/libretro/info/<core>_libretro.info
```

| Console                           | Core                                                                  | `savestate_features` | Savestate | Rewind                                                    |
| --------------------------------- | --------------------------------------------------------------------- | -------------------- | --------- | --------------------------------------------------------- |
| Atari - Jaguar                    | [Virtual Jaguar](https://docs.libretro.com/library/virtual_jaguar/)   | none (no savestates) | --        | Impossible                                                |
| Nintendo - GameCube (GCN)         | [Dolphin](https://docs.libretro.com/library/dolphin/)                 | `basic`              | --        | Refused by RetroArch                                      |
| Sony - PlayStation 2 (PS2)        | [LRPS2](https://docs.libretro.com/library/lrps2/)                     | `basic`              | --        | Refused by RetroArch                                      |
| The 3DO Company - 3DO             | [Opera](https://docs.libretro.com/library/opera/)                     | `basic`              | --        | Refused by RetroArch                                      |
| Nintendo - NES                    | [Mesen](https://docs.libretro.com/library/mesen/)                     | `deterministic`      | 1KB       | Works                                                     |
| Sega - Mega Drive                 | [Genesis Plus GX](https://docs.libretro.com/library/genesis_plus_gx/) | `deterministic`      | 26KB      | Works                                                     |
| Nintendo - SNES                   | [Snes9x](https://docs.libretro.com/library/snes9x/)                   | `deterministic`      | 102KB     | Works                                                     |
| Nintendo - Nintendo 64 (N64)      | [Mupen64Plus-Next](https://docs.libretro.com/library/mupen64plus/)    | `serialized`         | 986KB     | Works                                                     |
| Sony - PlayStation (PSX)          | [Beetle PSX HW](https://docs.libretro.com/library/beetle_psx_hw/)     | `deterministic`      | 1.1MB     | Works                                                     |
| Sega - Saturn (SS)                | [Beetle Saturn](https://docs.libretro.com/library/beetle_saturn/)     | `deterministic`      | 1.4MB     | Works                                                     |
| Sega - Dreamcast (DC)             | [Flycast](https://docs.libretro.com/library/flycast/)                 | `serialized`         | 3.0MB     | Works                                                     |
| Sony - PlayStation Portable (PSP) | [PPSSPP](https://docs.libretro.com/library/ppsspp/)                   | `serialized`         | 5.5MB     | Works                                                     |
| Nintendo - Nintendo DS (NDS)      | [melonDS DS](https://docs.libretro.com/library/melonds_ds/)           | `serialized`         |           | Works in NDS mode only: DSi mode has no savestates at all |

Earlier versions of this page said Flycast and PPSSPP crash at boot with rewind on, that Beetle Saturn is refused
at load over threaded audio, and that Beetle PSX HW's states are too big to be worth it. **None of that held up
when tested**: all four boot and run with rewind enabled, and the savestate sizes above (read off the `.state`
files RetroArch actually wrote) put Beetle PSX HW at 1.1MB, next to the 986KB of Mupen64Plus-Next, which had
rewind on all along. Turn rewind on everywhere the core allows it and raise `rewind_buffer_size`.

Two [Core Overrides](https://docs.libretro.com/guides/overrides/) come out of the table, covering
**different, only partly overlapping** sets of cores. Keep them apart: unsetting the right-analog axes is for
the dual-analog consoles (a camera or C-stick left bound to fast-forward scrubs the game whenever the player
looks around); disabling rewind is for cores that cannot rewind (`basic` savestates or none). Applying both
to every core, as an earlier version did, switches rewind off on cores that support it and unbinds the stick
on single-stick cores that want it.

The override dir is the core's runtime `library_name`, not its `.info` name: Dolphin reports `dolphin-emu`,
and `pcsx2` reports `LRPS2 (alpha)` (newer builds drop the `(alpha)`, so the dir follows the nightly). Files
live at `config/<library_name>/<library_name>.cfg`.

| `library_name`   | Axes → `nul` | L3/R3 → `nul` | `rewind_enable = "false"` | Why                                              |
| ---------------- | ------------ | ------------- | ------------------------- | ------------------------------------------------ |
| `Beetle PSX HW`  | yes          |               |                           | dual-analog; rewind stays on (L3/R3 + keyboard)  |
| `dolphin-emu`    | yes          |               | yes                       | dual-analog; `basic` savestates                  |
| `LRPS2 (alpha)`  | yes          | yes           | yes                       | dual-analog; PS2 games use stick clicks; `basic` |
| `Virtual Jaguar` |              |               | yes                       | no savestates                                    |

Flycast, PPSSPP, and Beetle Saturn take neither override: single-stick and rewind-capable (Flycast's only
override is the `vulkan` driver, in [Video drivers](#video-drivers)).

```ini
# axes: Beetle PSX HW, dolphin-emu, LRPS2 (alpha)
input_hold_fast_forward_axis = "nul"
input_rewind_axis = "nul"
# btns: LRPS2 (alpha) only
input_hold_fast_forward_btn = "nul"
input_rewind_btn = "nul"
# rewind: dolphin-emu, LRPS2 (alpha), Virtual Jaguar
rewind_enable = "false"
```

### Input latency: preemptive frames

- [Run-Ahead and Preemptive Frames](https://docs.libretro.com/guides/runahead/)

Emulators reproduce the 1-3 frames of lag the original hardware had, then add their own. Preemptive frames
runs the core ahead of the display and shows the result the moment the input is known, hiding it. It is the
cheaper half of a pair: run-ahead re-runs _every_ frame, preemptive frames only when the controller state
changes, for the same win. They are mutually exclusive.

```ini
# ~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
preemptive_frames_enable = "false"   # off globally; enabled per core
run_ahead_enabled = "false"
run_ahead_frames = "1"
```

**Off globally, on per core** (the opposite of rewind). RetroArch permits it only on a core declaring
`savestate_features = "deterministic"` and, on the rest, puts `Preemptive Frames unavailable...` on screen at
every launch. A global setting thus buys nothing on the non-deterministic cores and nags on all of them, so
enable it per core:

```bash
grep -l 'savestate_features = "deterministic"' ~/.local/share/flatpak/app/org.libretro.RetroArch/current/active/files/share/libretro/info/*.info
```

One frame is conservative: more is free only until it exceeds a game's own internal lag, past which the
picture jitters (per-game). Enable on the cheap deterministic cores (Stella, Gambatte, mGBA, Mesen, Snes9x,
Beetle PCE, Genesis Plus GX, PicoDrive). Everything else is `serialized` or `basic` and cannot take it at all
(ProSystem and Beetle Lynx included). Two cores clear the `deterministic` bar but are still left off:

| Core                                                              | Why not                                                                                                                  |
| ----------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| [Beetle Saturn](https://docs.libretro.com/library/beetle_saturn/) | The most expensive core in the set: interprets both SH-2s with no recompiler. An extra emulated frame is not affordable. |
| [Beetle PSX HW](https://docs.libretro.com/library/beetle_psx_hw/) | The only `deterministic` core here that is also hardware-rendered, the case the run-ahead docs warn against.             |

### Latency: swapchain images

```ini
# ~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
video_max_swapchain_images = "2"
```

Double rather than triple buffering: one less frame queued between the core and the screen. A desktop GPU will not
miss a deadline running 2D consoles, so the frame that triple buffering keeps in reserve only buys latency. Raise
back to `"3"` if frame pacing hiccups.

### Fullscreen and VRR

```ini
# ~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
video_fullscreen = "true"
video_windowed_fullscreen = "true"
```

RetroArch defaults to a window, where the compositor owns frame pacing. `windowed_fullscreen` makes
fullscreen borderless rather than an exclusive mode switch, which works under both X11 and Wayland (Wayland
has no exclusive fullscreen).

`vrr_runloop_enable` is off by default; turn it on only on a variable-refresh panel, which also needs VRR
enabled outside RetroArch (compositor setting under Wayland; `Option "VariableRefresh"` in `xorg.conf.d`
under X11, where it conflicts with `TearFree`). It is mutually exclusive with the other video-to-audio sync
methods, so it cannot combine with a swap interval above 1 or black frame insertion; a conflict shows as
audio drift with nothing visibly wrong. On a fixed-refresh panel leave VRR off and use BFI instead.

```ini
video_vsync = "true"                # VRR sync needs this on
video_swap_interval = "1"           # and this at 1
video_black_frame_insertion = "0"   # and BFI off; BFI is the fixed-refresh alternative
```

Other pinned globals (all off/absent by default):

| Key                                  | Value   | Why                                                                                                                    |
| ------------------------------------ | ------- | ---------------------------------------------------------------------------------------------------------------------- |
| `check_firmware_before_loading`      | `true`  | Refuse to launch a core whose required BIOS is missing, rather than boot a black screen or corrupt state.              |
| `video_threaded`                     | `false` | A no-op for hardware-rendered cores; on software ones it buys speed by breaking frame pacing and audio sync.           |
| `notification_show_autoconfig_fails` | `false` | A keyboard trips a "not configured in port N" toast every launch (no joypad profile) yet works anyway, so it is noise. |

### Shaders

- [RGC Shaders](https://github.com/retrogamecorps/RGC-Overlay-Pack/tree/main/RGC%20shaders)

Custom shaders must be added to the globally configured directory (see [this issue](https://github.com/flathub/org.libretro.RetroArch/issues/184)), which is
`~/.local/share/flatpak/app/org.libretro.RetroArch/current/active/files/share/libretro/shaders/` when
[RetroArch is installed via Flatpak](https://github.com/flathub/org.libretro.RetroArch).

Which type of shaders you can load is determined by the video driver used, and a preset in the wrong
format does not load at all:

| Video driver       | Shader type               |
| ------------------ | ------------------------- |
| gl (GL 2.x / GLES) | glsl (*.glsl, *.glslp)    |
| glcore             | slang (*.slang, *.slangp) |
| vulkan             | slang (*.slang, *.slangp) |

Recommended shader: sharp-shimmerless from [Retro Game Corps' pack](https://github.com/retrogamecorps/RGC-Overlay-Pack/tree/main/RGC%20shaders)

#### CRT Geom Deluxe on the Flip 2

The Flip 2 runs [CRT Geom Deluxe](https://github.com/libretro/slang-shaders/blob/master/crt/crt-geom-deluxe.slangp),
which is what settles that device's video driver. Deluxe is slang-only (there is no GLSL port), and the
Android RetroArch build compiles in `gl` and `vulkan` but **not `glcore`** (confirm by pulling the APK:
`libretroarch-activity.so` has no `[GLCore]` log strings, 94 `[Vulkan]` ones, and glslang + SPIRV-Cross).
So vulkan is the only slang-capable driver there, and it is the global.

Over plain `crt-geom`, which keeps the same curvature, tilt, corners, overscan and gaussian scanline beam,
Deluxe adds four things and costs five passes instead of one:

| Adds                 | Parameters                                                      | What it buys                                                                                                                                                                                      |
| -------------------- | --------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Real mask textures   | `mask_type` (1-20), `aperture_strength`, `aperture_brightboost` | Aperture grille, slot mask and delta triad as actual textures. `crt-geom`'s `DOTMASK` is a procedural 2-phase RGB toggle with no brightness compensation, so raising it only darkens the picture. |
| Phosphor persistence | `phosphor_power`, `phosphor_amplitude`                          | Frame-to-frame afterglow. This is what makes 30fps dither-blending read correctly: Genesis transparency, PSX dithering.                                                                           |
| Halation             | `halation`, `width`                                             | Light bleeding through the glass into neighbouring phosphors. `crt-geom` has none.                                                                                                                |
| Raster bloom         | `rasterbloom`                                                   | The raster swells as the image brightens, like a real beam.                                                                                                                                       |

Two cores stay on `gl` and therefore get no shader. **Mupen64Plus-Next**, because GLideN64 is an OpenGL
renderer that fails to load content at all under the vulkan driver, and ParaLLEl-RDP (the Vulkan path)
needs `VK_KHR_8bit_storage`, which no Adreno driver exposes. **PPSSPP**, because the libretro core's
Vulkan path on Android has a long run of crash reports, unlike standalone PPSSPP, whose own docs do
recommend Vulkan. Pin both with a per-core override rather than relying on `driver_switch_enable`:
switching the driver after the core is instantiated is itself a crash trigger.

Masks come out dim at 1080p on a handheld panel, so `aperture_brightboost` is the first parameter to
reach for. `halation` and `phosphor_amplitude` at 0 drop the expensive passes and leave roughly plain
`crt-geom` with real masks, which is the fallback if a core cannot hold 60fps.

### Thumbnails

On Flatpak installs, thumbnails are located in `~/.var/app/org.libretro.RetroArch/config/retroarch/thumbnails/`

n.b. Thumbnail filenames cannot contain ampersand "&" characters. If the ROM name contains an ampersand, then replace it with an underscore "_" in the filenames of its thumbnails. For example, if a ROM is named "Sonic & Knuckles + Sonic The Hedgehog 3 (USA).md", its thumbnails must be named
[Sonic _ Knuckles + Sonic The Hedgehog 3 (USA).png](https://thumbnails.libretro.com/Sega%20-%20Mega%20Drive%20-%20Genesis/Named_Boxarts/Sonic%20_%20Knuckles%20%2B%20Sonic%20The%20Hedgehog%203%20%28USA%29.png).

### Video drivers

- [Changing behavior of “gl” and “glcore” video drivers](https://www.libretro.com/index.php/changing-behavior-of-gl-and-glcore-video-drivers/)

On the desktop the global driver is `glcore` and three cores are overridden to `vulkan`. See
[Why the global video driver stays glcore](#why-the-global-video-driver-stays-glcore) for why it is not the other
way around. The Flip 2 inverts this (global `vulkan`, two cores pinned back to `gl`) because Android has no
`glcore` driver and slang shaders need one that is not `gl`: see
[CRT Geom Deluxe on the Flip 2](#crt-geom-deluxe-on-the-flip-2).

1. Navigate to Settings -> Core
1. Set "Allow Cores to Switch the Video Driver" to "On"
1. Navigate to Settings -> Drivers
1. Set "Video Driver" to "glcore" on Linux or "d3d12" on Xbox Series
1. Save the configuration, and restart RetroArch
1. Create a [Core Override](https://docs.libretro.com/guides/overrides/) file for each of the following cores:

| Console                  | Core             | Video driver on Linux             | Video driver on Xbox Series |
| ------------------------ | ---------------- | --------------------------------- | --------------------------- |
| Nintendo - Nintendo 64   | Mupen64Plus-Next | vulkan (required by ParaLLEl-RDP) | gl                          |
| Nintendo - GameCube      | Dolphin          | -- (global glcore)                | d3d11                       |
| Sega - Dreamcast         | Flycast          | vulkan                            | d3d11                       |
| Sony - PlayStation (PSX) | Beetle PSX       | --                                | d3d12                       |
| Sony - PlayStation (PSX) | Beetle PSX HW    | vulkan                            | --                          |

```ini
# Set the default video driver to "glcore":
# ~/.var/app/org.libretro.RetroArch/config/retroarch/retroarch.cfg
video_driver = "glcore"

# Set Flycast to "vulkan" (same for "Beetle PSX HW" and "Mupen64Plus-Next")
# ~/.var/app/org.libretro.RetroArch/config/retroarch/config/Flycast/Flycast.cfg
video_driver = "vulkan"
```

Mupen64Plus-Next is set here rather than left to "Allow Cores to Switch the Video Driver" because hot-switching
that core to Vulkan mid-session crashes it
([mupen64plus-libretro-nx#370](https://github.com/libretro/mupen64plus-libretro-nx/issues/370)). An override is
applied before video init, so the core comes up on Vulkan instead of moving to it.

## Games

### Arcade

```text
19XX - The War Against Destiny
After Burner II
Alien vs. Predator
Aliens
Arkanoid
Armed Police Batrider
Armored Warriors
Battle Garegga
Cadillacs and Dinosaurs
Captain Commando
Darius Gaiden - Silver Hawk
DoDonPachi
Donkey Kong
Dungeons & Dragons - Shadow over Mystara
ESP Ra.De. - A.D.2018 Tokyo
Final Fight
Gauntlet II
Ghouls'n Ghosts
Giga Wing
Gradius II - GOFER no Yabou
Gunbird 2
Hyper Street Fighter II - The Anniversary Edition
JoJo's Bizarre Adventure
King of Dragons, The
Knights of the Round
Mars Matrix - Hyper Solid Shooting
Marvel Super Heroes
Marvel vs. Capcom - Clash of Super Heroes
Metal Black
Mystic Warriors
Nemesis
Pac-Man
Pang
Progear
Punisher, The
Q*bert
R-Type
Robotron - 2084
Salamander
Simpsons, The
Smash T.V.
Strider
Sunset Riders
Super Puzzle Fighter II Turbo
Teenage Mutant Ninja Turtles
Truxton II
Vampire Savior - The Lord of Vampire
Warriors of Fate
X-Men
X-Men vs. Street Fighter
```

### Atari - 2600 - September 11, 1977

```text
Adventure
Chopper Command
Demon Attack
Enduro
Frogger
H.E.R.O.
Kaboom!
Keystone Kapers
MegaMania - A Space Nightmare
Missile Command
Montezuma's Revenge - Featuring Panama Joe
Pitfall II - Lost Caverns
Pitfall! - Pitfall Harry's Jungle Adventure
River Raid
Solaris
Space Invaders
Warlords
Yars' Revenge
```

### Atari - 7800 - May 1986

```text
Alien Brigade
Asteroids
Ballblazer
Centipede
Commando
Desert Falcon
Dig Dug
Donkey Kong Junior
Food Fight
Galaga
Joust
Mario Bros.
Midnight Mutants
Ms. Pac-Man
Ninja Golf
Pole Position II
Winter Games
Xevious
```

### Atari - Jaguar - November 23, 1993

```text
Alien vs Predator
Attack of the Mutant Penguins
Cannon Fodder
Defender 2000
Flashback - The Quest for Identity
International Sensible Soccer
Iron Soldier
Pinball Fantasies
Power Drive Rally
Protector - Special Edition
Raiden
Rayman
Ruiner Pinball
Skyhammer
Super Burnout
Tempest 2000
Wolfenstein 3D
Worms
```

### Atari - Lynx - September 1, 1989

```text
Battle Wheels
Blue Lightning
Chip's Challenge
Crystal Mines II
Eye of the Beholder
Gates of Zendocon
Klax
Ninja Gaiden
Rampart
RoadBlasters
Rygar
S.T.U.N. Runner
Shadow of the Beast
Shanghai
Todd's Adventures in Slime World
Toki
Tournament Cyberball
Warbirds
Xenophobe
Xybots
Zaku
Zarlor Mercenary
```

### NEC - PC Engine CD - TurboGrafx-CD - December 4, 1988

```text
Akumajou Dracula X - Chi no Rondo (Castlevania - Rondo of Blood)
Bonk III - Bonk's Big Adventure
Cosmic Fantasy 2
Dragon Slayer - The Legend of Heroes
Dungeon Explorer II
Gate of Thunder + Bonk's Adventure + Bonk's Revenge
Lords of Thunder
Spriggan Mark 2 - Re Terraform Project
Valis III
Valis IV
Wonder Boy III - Monster Lair
Ys Book I & II
Ys IV - The Dawn of Ys
```

### NEC - PC Engine - TurboGrafx 16 (PCE, TG-16) - October 30, 1987

```text
Air Zonk
Alien Crush
Blazing Lazers
Bloody Wolf
Bomberman '93
Bonk's Adventure
Bonk's Revenge
Cadash
Devil's Crush
Dragon's Curse
Dungeon Explorer
Galaga '90
Legendary Axe, The
Magical Chase
Military Madness
Neutopia
Neutopia II
New Adventure Island
Ninja Spirit
Parasol Stars - The Story of Bubble Bobble III
Soldier Blade
Splatterhouse
```

### Nintendo - Game Boy (GB) - April 21, 1989

```text
Balloon Kid
BurgerTime Deluxe
Castlevania II - Belmont's Revenge
Donkey Kong
Final Fantasy Adventure
Gargoyle's Quest
Gradius - The Interstellar Assault
Great Greed
Kid Icarus - Of Myths and Monsters
Kirby's Dream Land
Kirby's Dream Land 2
Mario's Picross
Mega Man V
Metroid II - Return of Samus
Mole Mania
Operation C
Pokemon - Yellow Version - Special Pikachu Edition
Super Mario Land
Super Mario Land 2 - 6 Golden Coins
Tetris - Rosy Retrospection
Tiny Toon Adventures - Babs' Big Break
Wario Land - Super Mario Land 3
```

### Nintendo - Game Boy Advance (GBA) - March 21, 2001

```text
Advance Wars
Advance Wars 2 - Black Hole Rising
Alien Hominid
Apotris
Asterix & Obelix XXL
Astro Boy - Omega Factor
Banjo-Kazooie - Grunty's Revenge
Bookworm
Breath of Fire
Castlevania - Aria of Sorrow
Chessmaster
Double Dragon Advance
Dragon Ball Z - Buu's Fury
Dragon Ball Z - The Legacy of Goku II
Drill Dozer
F-Zero - Maximum Velocity
Final Fantasy Tactics Advance
Final Fantasy V Advance
Fire Emblem
Fire Emblem - The Sacred Stones
Game & Watch Gallery 4
Golden Sun
Golden Sun - The Lost Age
Goodboy Galaxy (demo)
Gunstar Super Heroes
Hamtaro - Ham-Ham Games
Hamtaro - Ham-Ham Heartbreak
Harvest Moon - Friends of Mineral Town
Kirby & The Amazing Mirror
Kirby - Nightmare in Dream Land
Legend of Zelda, The - The Minish Cap
Lord of the Rings, The - The Two Towers
Mario & Luigi - Superstar Saga
Mario Kart - Super Circuit
Mega Man - Battle Network 3 - Blue Version
Metroid - Zero Mission
Metroid Fusion
Mother 3
Ninja Five-0
Pokemon - Emerald Version
Pokemon - LeafGreen Version
Pokemon Mystery Dungeon - Red Rescue Team
Pokemon Pinball - Ruby & Sapphire
Pokemon Unbound
Shining Force - Resurrection of the Dark Dragon
Sigma Star Saga
Sonic Advance
Sonic Advance 2
Sonic Advance 3
Sonic Pinball Party
Spider-Man - Mysterio's Menace
Spyro 2 - Season of Flame
TMNT
Tony Hawk's Pro Skater 2
Ultimate Card Games
Wario Land 4
WarioWare, Inc. - Mega Microgame$!
```

### Nintendo - Game Boy Color (GBC) - October 21, 1998

```text
Bionic Commando - Elite Forces
Dragon Warrior I & II
Dragon Warrior III
Dragon Warrior Monsters 2 - Tara's Adventure
Game & Watch Gallery 2
Game & Watch Gallery 3
Harry Potter and the Chamber of Secrets
Harry Potter and the Sorcerer's Stone
Legend of Zelda, The - Link's Awakening DX
Legend of Zelda, The - Oracle of Ages
Legend of Zelda, The - Oracle of Seasons
Magi Nation
Mario Tennis
Metal Gear Solid
Pokemon - Crystal Version
Pokemon Pinball
Pokemon Trading Card Game
Revelations - The Demon Slayer
Shantae
Tobu Tobu Girl Deluxe
Wario Land 3
Wario Land II
Wendy - Every Witch Way
```

### Nintendo - GameCube (GCN) - September 14, 2001

```text
Animal Crossing
Baten Kaitos - Eternal Wings and the Lost Ocean
Beyond Good & Evil
Chibi-Robo! Plug into Adventure!
Eternal Darkness - Sanity's Requiem
F-Zero GX
Fire Emblem - Path of Radiance
Gotcha Force
Ikaruga
Incredible Hulk, The - Ultimate Destruction
Killer7
Kirby Air Ride
Legend of Zelda, The - The Wind Waker
Legend of Zelda, The - Twilight Princess
Luigi's Mansion
Mario Kart - Double Dash!!
Metroid Prime
Metroid Prime 2 - Echoes
NBA Street Vol. 2
Need for Speed - Underground 2
Paper Mario - The Thousand-Year Door
Pikmin
Pikmin 2
Resident Evil
Resident Evil 4
Skies of Arcadia Legends
Sonic Adventure 2 - Battle
SSX Tricky
Star Wars - Rogue Squadron II - Rogue Leader
Super Mario Sunshine
Super Monkey Ball
Super Smash Bros. Melee
Tales of Symphonia
TimeSplitters 2
Tony Hawk's Pro Skater 3
Viewtiful Joe
```

### Nintendo - Nintendo 3DS (3DS) - February 26, 2011

```text
Ace Combat - Assault Horizon Legacy+
Azure Striker Gunvolt - Striker Pack
Bravely Default
Bravely Second - End Layer
Donkey Kong Country Returns 3D
Etrian Odyssey IV - Legends of the Titan
Etrian Odyssey V - Beyond the Myth
Fantasy Life
Fire Emblem - Awakening
Fire Emblem Fates - Conquest
Kid Icarus - Uprising
Kirby - Planet Robobot
Legend of Zelda, The - A Link Between Worlds
Luigi's Mansion - Dark Moon
Mario & Luigi - Dream Team
Mario Kart 7
Persona Q - Shadow of the Labyrinth
Phoenix Wright - Ace Attorney - Dual Destinies
Phoenix Wright - Ace Attorney - Spirit of Justice
Pokemon Ultra Sun
Pokemon X
Professor Layton and the Azran Legacy
Professor Layton and the Miracle Mask
Professor Layton vs. Phoenix Wright - Ace Attorney
Rhythm Paradise Megamix
Shin Megami Tensei - Devil Summoner - Soul Hackers
Shin Megami Tensei - Devil Survivor 2 - Record Breaker
Shin Megami Tensei - Strange Journey Redux
Shin Megami Tensei IV
Shin Megami Tensei IV - Apocalypse
Shovel Knight
SteamWorld Heist
Steamworld Dig
Super Mario 3D Land
Tales of the Abyss
Theatrhythm Final Fantasy - Curtain Call
Tomodachi Life
Zero Escape - Virtue's Last Reward
Zero Escape - Zero Time Dilemma
```

### Nintendo - Nintendo 64 (N64) - June 23, 1996

```text
1080 Snowboarding
Banjo-Kazooie
Banjo-Tooie
Beetle Adventure Racing!
Blast Corps
Body Harvest
Bomberman 64
Castlevania - Legacy of Darkness
Conker's Bad Fur Day
Cruis'n World
Diddy Kong Racing
Donkey Kong 64
Doom 64
Excitebike 64
F-Zero X
Goemon's Great Adventure
GoldenEye 007
Harvest Moon 64
Indiana Jones and the Infernal Machine
International Superstar Soccer 2000
Jet Force Gemini
Killer Instinct Gold
Kirby 64 - The Crystal Shards
Legend of Zelda, The - Majora's Mask
Legend of Zelda, The - Ocarina of Time
Mario Golf
Mario Kart 64
Mario Party 3
Mario Tennis
Mischief Makers
Mystical Ninja Starring Goemon
Ogre Battle 64 - Person of Lordly Caliber
Paper Mario
Perfect Dark
Pilotwings 64
Pokemon Puzzle League
Pokemon Snap
Pokemon Stadium 2
San Francisco Rush - Extreme Racing
SpaceStation Silicon Valley
Star Fox 64
Star Wars - Rogue Squadron
Star Wars Episode I - Racer
Super Mario 64
Super Smash Bros.
Turok - Dinosaur Hunter
Turok 2 - Seeds of Evil
Tsumi to Batsu - Hoshi no Keishousha (Sin and Punishment - Successor of the Earth)
Wave Race 64 - Kawasaki Jet Ski
WCW-nWo Revenge
WinBack - Covert Operations
WWF No Mercy
Yoshi's Story
```

### Nintendo - Nintendo DS (NDS) - November 21, 2004

```text
Advance Wars - Dual Strike
Another Code - Two Memories
Apollo Justice - Ace Attorney
Bangai-O Spirits
Castlevania - Dawn of Sorrow
Castlevania - Order of Ecclesia
Castlevania - Portrait of Ruin
Contra 4
Dragon Quest IV - Chapters of the Chosen
Dragon Quest IX - Sentinels of the Starry Skies
Dragon Quest V - Hand of the Heavenly Bride
Dragon Quest VI - Realms of Revelation
Elite Beat Agents
Etrian Odyssey
Etrian Odyssey II - Heroes of Lagaard
Etrian Odyssey III - The Drowned City
Final Fantasy III
Fire Emblem - Shadow Dragon
Ghost Trick - Phantom Detective
Grand Theft Auto - Chinatown Wars
Hotel Dusk - Room 215
Kingdom Hearts - 358-2 Days
Kirby - Canvas Curse
Legend of Zelda, The - Phantom Hourglass
Mario & Luigi - Bowser's Inside Story
Mario Kart DS
Mega Man Zero Collection
Mega Man ZX
Meteos
Might & Magic - Clash of Heroes
New Super Mario Bros.
Nine Hours, Nine Persons, Nine Doors
Peggle Dual Shot
Phoenix Wright - Ace Attorney
Phoenix Wright - Ace Attorney - Justice for All
Phoenix Wright - Ace Attorney - Trials and Tribulations
Picross DS
Pokemon - Black Version 2
Pokemon - HeartGold Version
Pokemon - Platinum Version
Pokemon Mystery Dungeon - Explorers of Sky
Professor Layton and the Curious Village
Professor Layton and the Diabolical Box
Professor Layton and the Unwound Future
Radiant Historia
Retro Game Challenge
Rune Factory 3 - A Fantasy Harvest Moon
Shin Megami Tensei - Devil Survivor
Solatorobo - Red the Hunter
Sonic Rush
Trauma Center - Under the Knife
WarioWare - Touched!
World Ends with You, The
```

### Nintendo - Nintendo Entertainment System (FC, NES) - October 18, 1985

```text
Adventure Island 3
Adventures of Lolo
Adventures of Lolo 2
Adventures of Lolo 3
Alwas Awakening
Baseball Stars
Batman - The Video Game
Battletoads
Bionic Commando
Blades of Steel
Blaster Master
Bubble Bobble
Bucky O'Hare
Castlevania
Castlevania II - Simon's Quest
Castlevania III - Dracula's Curse
Chip 'n Dale - Rescue Rangers
Chip 'n Dale - Rescue Rangers 2
Cobra Triangle
Contra
Crystalis
Darkwing Duck
Donkey Kong
Double Dragon II - The Revenge
Double Dribble
Dr. Mario
DuckTales
Excitebike
Faxanadu
Final Fantasy
G.I. Joe - A Real American Hero
Ghosts'n Goblins
Gradius
Guardian Legend, The
Gun Nac
Journey to Silius
Kid Icarus
Kirby's Adventure
Legend of Zelda, The
Life Force
Little Nemo - The Dream Master
Little Samson
Maniac Mansion
Mega Man
Mega Man 2
Mega Man 3
Mega Man 4
Mega Man 5
Mega Man 6
Metroid
Might and Magic - Book One - Secret of the Inner Sanctum
NES Open Tournament Golf
Ninja Gaiden
Ninja Gaiden II - The Dark Sword of Chaos
Pac-Man - Championship Edition
Paperboy
Pin Bot
Punch-Out!!
Q-bert
R.C. Pro-Am
River City Ransom
Rygar
Shatterhand
StarTropics
Summer Carnival '92 - Recca
Super C
Super Dodge Ball
Super Mario Bros.
Super Mario Bros. 2
Super Mario Bros. 3
Tecmo Super Bowl
Tecmo Super Bowl 2024
Teenage Mutant Ninja Turtles III - The Manhattan Project
Vice - Project Doom
Wizardry - Proving Grounds of the Mad Overlord
Zelda II - The Adventure of Link
Zoda's Revenge - StarTropics II
```

### Nintendo - Super Nintendo Entertainment System (SFC, SNES) - November 21, 1990

```text
ActRaiser
Adventures of Batman & Robin, The
Aerobiz Supersonic
Arkanoid
Axelay
Bahamut Lagoon (English translation)
Batman Returns
Biker Mice from Mars
Breath of Fire II
Chrono Trigger
Contra III - The Alien Wars
Demon's Crest
Donkey Kong Country
Donkey Kong Country 2 - Diddy's Kong Quest
Donkey Kong Country 3 - Dixie Kong's Double Trouble!
EarthBound
EarthBound Beginnings
F-Zero
Final Fantasy - Mystic Quest
Final Fantasy II
Final Fantasy III
Fire Emblem - Seisen no Keifu
Gradius III
Harvest Moon
Hook
Illusion of Gaia
Ken Griffey Jr. Presents Major League Baseball
Killer Instinct
King of Dragons
Kirby Super Star
Kirby's Dream Course
Kirby's Dream Land 3
Legend of the Mystical Ninja, The
Legend of Zelda, The - A Link to the Past
Lemmings
Lion King, The
Live A Live
Lufia & the Fortress of Doom
Lufia II - Rise of the Sinistrals
Magical Quest Starring Mickey Mouse, The
Mario Paint
Marvel Super Heroes in War of the Gems
Mega Man 7
Mega Man X
Mega Man X2
Mega Man X3
Metal Warriors
Pilotwings
Plumber For All Seasons, A
Pocky & Rocky 2
Rendering Ranger R2
seaQuest DSV
Secret of Mana
Shin Kidou Senki Gundam W - Endless Duel
Side Pocket
SimCity 2000 - The Ultimate City Simulator
Soul Blazer
Space Megaforce
Sparkster
Star Fox
Star Fox 2
Star Fox EX
Star Trek - The Next Generation - Future's Past
Street Fighter II Turbo
Super Adventure Island II
Super Castlevania IV
Super Double Dragon
Super Ghouls 'N Ghosts
Super Mario All-Stars
Super Mario Kart
Super Mario RPG - Legend of the Seven Stars
Super Mario World
Super Mario World 2 - Yoshi's Island
Super Metroid
Super Punch-Out!!
Super Tennis
Super Turrican 2
Teenage Mutant Ninja Turtles - Tournament Fighters
Teenage Mutant Ninja Turtles IV - Turtles in Time
Terranigma
Tetris Attack
Trials of Mana
U.N. Squadron
Where in the World Is Carmen Sandiego
Wild Guns
X-Men - Mutant Apocalypse
Ys V - Ushinawareta Suna no Miyako Kefin
Zombies Ate My Neighbors
```

### Pico-8 - April 2015

```text
Alpine Alpaca
Ascent
Beckon the Hellspawn
Birds With Guns
Breakout Hero
Cab Ride
Celeste
Cherry Bomb
Combo Pool
Dank Tomb
Dinky Kong
Dusk Child
Golf Sunday
High Stakes
Just One Boss
Kalikan
Lair, The
Low Mem Sky
Mai-Chan's Sweet Buns
Marballs 2
Mistigri
Mot's 8-Ball Pool
Mot's Grand Prix
Pico World Race
PICOHOT
PICORACER-2048
POOM
Porklike
Shooting Star
Steel Surge Revolution
Suika Game Demake
Swordfish
Wizards Rule
Yggdrasil
```

### Sega - 32X - November 21, 1994

```text
After Burner Complete
Blackthorne
Knuckles' Chaotix
Kolibri
Mortal Kombat II
NBA Jam - Tournament Edition
Pitfall - The Mayan Adventure
Space Harrier
Star Trek - Starfleet Academy - Starship Bridge Simulator
Star Wars Arcade
Stellar Assault
Tempo
Virtua Racing Deluxe
WWF WrestleMania - The Arcade Game
Zaxxon's Motherbase 2000
```

### Sega - Dreamcast (DC) - November 27, 1998

```text
Bangai-O
Border Down
Capcom vs. SNK
ChuChu Rocket!
Crazy Taxi
Cyber Troopers - Virtual-On - Oratorio Tangram
Dead or Alive 2
Dynamite Cop!
Fatal Fury - Mark of the Wolves
Fur Fighters
Grandia II
Hydro Thunder
Jet Grind Radio
Le Mans 24 Hours
Legacy of Kain - Soul Reaver
Mars Matrix
Marvel vs. Capcom 2
MDK2
MSR - Metropolis Street Racer
NBA 2K1
NFL 2K2
NFL Blitz 2000
Phantasy Star Online Ver. 2
Power Stone
Power Stone 2
Project Justice
Rayman 2 - The Great Escape
Re-Volt
Record of Lodoss War
Resident Evil - Code - Veronica
Rez
Samba de Amigo
Shenmue
Shenmue II
Sonic Adventure
Soulcalibur
Space Channel 5
Spider-Man
Street Fighter Alpha 3
Street Fighter III - 3rd Strike
Super Street Fighter II X for Matching Service
Sword of the Berserk - Guts' Rage
Tony Hawk's Pro Skater 2
Toy Commander
Under Defeat
Virtua Fighter 3tb
Virtua Tennis
```

### Sega - Game Gear (GG) - October 6, 1990

```text
Ax Battler - A Legend of Golden Axe
Castle of Illusion Starring Mickey Mouse
Coca-Cola Kid
Columns
Crystal Warriors
Defenders of Oasis
Dragon Crystal
Fantasy Zone
GG Aleste 3
Gojira - Kaijuu Daishingeki (Godzilla - Monsters Attack)
Joe Montana Football
Jurassic Park
Legend of Illusion Starring Mickey Mouse
Lucky Dime Caper Starring Donald Duck, The
Lunar - Sanposuru Gakuen
Magical Puzzle Popils
Mighty Morphin Power Rangers - The Movie
Power Strike II
Shining Force Gaiden - Final Conflict
Shinobi
Shinobi II - The Silent Fury
Sonic Drift 2
Sonic the Hedgehog - Triple Trouble
Sylvan Tale
Tails Adventure
World Series Baseball '95
X-Men
```

### Sega - Master System - Mark III (MS) - October 20, 1985

```text
Alex Kidd in Miracle World
Alex Kidd in Shinobi World
Asterix
Black Belt
California Games
Deep Duck Trouble Starring Donald Duck
Double Dragon
Fantasy Zone II
Golden Axe Warrior
Golvellius - Valley of Doom
Hang On
Land of Illusion Starring Mickey Mouse
Master of Darkness
Masters of Combat
Miracle Warriors - Seal of the Dark Lord
Ninja Gaiden
Phantasy Star
Power Strike
Prince of Persia
Psycho Fox
Rampage
Rastan
Shinobi
Sonic the Hedgehog
Ultima IV - Quest of the Avatar
Wonder Boy in Monster Land
Wonder Boy in Monster World
```

### Sega - Mega-CD - Sega CD - December 12, 1991

```text
AH3 - Thunderstrike
Amazing Spider-Man vs. The Kingpin, The
Android Assault - The Revenge of Bari-Arm
Batman Returns
Dark Wizard
Dune
Earthworm Jim - Special Edition
Ecco the Dolphin
Eternal Champions - Challenge from the Dark Side
Final Fight CD
Keio Flying Squadron
Lunar - Eternal Blue
Mickey Mania - The Timeless Adventures of Mickey Mouse
Mortal Kombat
NHL '94
Night Trap
Popful Mail
Road Avenger
Robo Aleste
Secret of Monkey Island, The
Sewer Shark
Shining Force CD
Silpheed
Snatcher
Sol-Feace
Sonic CD
Soulstar
Space Ace
Terminator, The
Vay
```

### Sega - Mega Drive - Genesis (MD) - October 29, 1988

```text
Aladdin
Alien Soldier
Altered Beast
Bare Knuckle III (Streets of Rage III)
Beyond Oasis
Blades of Vengeance
Castlevania - Bloodlines
Comix Zone
Contra - Hard Corps
Crusader of Centy
Desert Strike - Return to the Gulf
Dune - The Battle for Arrakis
Dynamite Headdy
Earthworm Jim 2
Fix-It Felix Jr.
Ghostbusters
Ghouls'n Ghosts
Golden Axe
Golden Axe II
Greatest Heavyweights
Gunstar Heroes
Herzog Zwei
Jungle Book, The
Jungle Strike
Jurassic Park - Rampage Edition
Kid Chameleon
Landstalker
Light Crusader
Lost Vikings, The
Madden NFL 95
Marble Madness
McDonald's Treasure Land Adventure
Mega Turrican
Michael Jackson's Moonwalker
Micro Machines 2 - Turbo Tournament
Monster World IV
MUSHA - Metallic Uniframe Super Hybrid Armor
Mutant League Football
Mutant League Hockey
NBA Live 96
NFL Sports Talk Football '93 Starring Joe Montana
NHL '94 - 2024 Edition
OutRun
Phantasy Star II
Phantasy Star IV
Populous
QuackShot Starring Donald Duck
Ranger X
Revenge of Shinobi, The
Ristar
Road Rash 3
Rocket Knight Adventures
Sagaia
Shadow Dancer - The Secret of Shinobi
Shadowrun
Shining Force II
Shinobi III - Return of the Ninja Master
Sonic 3 Complete
Sonic Spinball
Sonic the Hedgehog
Sonic the Hedgehog 2
Sparkster
Splatterhouse 3
Streets of Rage
Streets of Rage 2
Sub-Terrania
Super Hang-On
Super Monaco GP
Super Thunder Blade
Sword of Vermilion
Teenage Mutant Ninja Turtles - Shredder's Re-Revenge
Teenage Mutant Ninja Turtles - The Hyperstone Heist
Thunder Force IV
ToeJam & Earl
ToeJam & Earl in Panic on Funkotron
Ultracore
Urban Strike
Vectorman
World of Illusion Starring Mickey Mouse and Donald Duck
X-Men
X-Men 2 - Clone Wars
```

### Sega - Saturn (SS) - November 22, 1994

```text
Astal
Baku Baku Animal - World Zookeeper Contest
Batsugun
Bug!
Bulk Slash
Burning Rangers
Daytona USA - Championship Circuit Edition
DecAthlete
Dragon Force
Duke Nukem 3D
Grandia
Guardian Heroes
Keio Flying Squadron 2
Legend of Oasis, The
Magical Night Dreams - Cotton 2
Manx TT SuperBike
NiGHTS into Dreams...
Panzer Dragoon
Panzer Dragoon II Zwei
Panzer Dragoon Saga
Powerslave
Radiant Silvergun
Saturn Bomberman
Sega Rally Championship
Shining Force III Collection Deluxe
Shining the Holy Ark
Shippuu Mahou Daisakusen - Kingdom-Grandprix
Silhouette Mirage
Stellar Assault SS
Street Fighter Alpha 2
Ultimate Mortal Kombat 3
Virtua Cop 2
Virtua Fighter 2
Virtua Fighter Remix
Virtual On - Cyber Troopers
World Series Baseball 98
X-Men - Children of the Atom
```

### SNK - Neo Geo - April 26, 1990

- Arcade MVS romsets (`.zip`); run on the fbneo core, which opens the zip itself. The `neogeo.zip` BIOS rides in the BIOS set.

```text
Bang Bead
Blazing Star
Captain Tomaday
Ganryu
King of Fighters '99, The
King of Fighters 2000, The
King of Fighters 2002, The
King of the Monsters 2
Magical Drop III
Matrimelee
Metal Slug
Metal Slug 3
Metal Slug 5
Metal Slug X
Neo Bomberman
Nightmare in the Dark
Ninja Master's
Prehistoric Isle 2
Rage of the Dragons
Real Bout Fatal Fury 2
Samurai Shodown IV
Samurai Shodown V Special
Sengoku 3
Shock Troopers
Shock Troopers - 2nd Squad
SNK vs. Capcom - SVC Chaos
Spin Master
Strikers 1945 Plus
Waku Waku 7
World Heroes Perfect
Zed Blade
Zupapa!
```

### SNK - Neo Geo CD - September 9, 1994

- Redump `Japanese Romaji ~ English` dual titles; run on the NeoCD core (`.chd`). The 1999+ Neo Geo library never came to CD and needs the arcade fbneo core instead.

```text
2020 Super Baseball
Bakumatsu Roman - Gekka no Kenshi ~ The Last Blade
Baseball Stars 2
Big Tournament Golf ~ Neo Turf Masters
Burning Fight
Choutetsu Brikin'ger ~ Ironclad - Tesshou Rusha
Crossed Swords II
Double Dragon
Far East of Eden - Tengai Makyou Shinden ~ Far East of Eden - Kabuki Klash
Flying Power Disc ~ Windjammers
Garou Densetsu Special ~ Fatal Fury Special
Last Blade 2, The
Last Hope (homebrew)
Last Resort
League Bowling
Magician Lord
Mutation Nation
NAM-1975
Ninja Commando
Power Spikes II
Pulstar
Puzzle Bobble ~ Bust-A-Move
Raguy ~ Blue's Journey
Robo Army
Ryuuko no Ken 2 ~ Art of Fighting 2
Sengoku Denshou 2 ~ Sengoku 2
Shin Samurai Spirits - Haoumaru Jigokuhen ~ Samurai Shodown II
Shinsetsu Samurai Spirits - Bushidou Retsuden (English translation)
Sonic Wings 2 ~ Aero Fighters 2
Tokuten-ou 3 - Eikou e no Chousen ~ Super Sidekicks 3 - The Next Glory
Top Hunter - Roddy & Cathy
Twinkle Star Sprites
Viewpoint
```

### SNK - Neo Geo Pocket Color (NGPC) - March 19, 1999

```text
Big Bang Pro Wrestling
Biomotor Unitron
Dark Arms - Beast Buster 1999
Dive Alert - Becky's Version
Fantastic Night Dreams - Cotton
Faselei!
King of Fighters R-2 - Pocket Fighting Series
Last Blade, The - Beyond the Destiny
Metal Slug - 1st Mission
Metal Slug - 2nd Mission
Puzzle Link 2
Samurai Shodown! 2 - Pocket Fighting Series
SNK Gals' Fighters
SNK vs. Capcom - Card Fighters' Clash - Capcom Version
SNK vs. Capcom - Card Fighters' Clash - SNK Version
SNK vs. Capcom - The Match of the Millennium
Sonic The Hedgehog - Pocket Adventure
```

### Sony - PlayStation (PSX) - December 3, 1994

```text
Ace Combat 3 - Electrosphere
Alundra
Ape Escape
Arcade's Greatest Hits - The Midway Collection 2
Armored Core
Battle Arena Toshinden
Brave Fencer Musashi
Breath of Fire III
Breath of Fire IV
Bushido Blade
Bust-A-Move 2 - Arcade Edition
Castlevania - Symphony of the Night
Chrono Cross
Colony Wars
Crash Bandicoot
Crash Bandicoot - Warped
Crash Bandicoot 2 - Cortex Strikes Back
CTR - Crash Team Racing
Diablo
Doom
Dragon Warrior VII
Driver - You Are the Wheelman
Einhaender
Final Fantasy IX
Final Fantasy VII
Final Fantasy VIII
Front Mission 3
Gex - Enter the Gecko
Gran Turismo 2 - Arcade Mode
Gran Turismo 2 - Simulation Mode
Gundam Battle Assault 2
Hot Shots Golf
I.Q - Intelligent Qube
Jade Cocoon - Story of the Tamamayu
Jumping Flash!
Klonoa - Door to Phantomile
Legend of Dragoon, The
MediEvil
Mega Man 8
Mega Man Legends
Mega Man Legends 2
Mega Man X4
Metal Gear Solid
Misadventures of Tron Bonne, The
NBA Jam 22
Oddworld - Abe's Exoddus
Policenauts
R-Type Delta
R4 - Ridge Racer Type 4
SaGa Frontier
Silent Hill
Spyro 2 - Ripto's Rage!
Spyro the Dragon
Suikoden
Suikoden II
Syphon Filter
Tekken 3
Tomb Raider
Tomba!
Twisted Metal 2
Vagrant Story
Valkyrie Profile
Vandal Hearts
Vib-Ribbon
Wild Arms
Wipeout XL
Xenogears
```

### Sony - PlayStation 2 (PS2) - March 4, 2000

```text
Ace Combat 04 - Shattered Skies
Ace Combat 5 - The Unsung War
Ace Combat Zero - The Belkan War
Baldur's Gate - Dark Alliance
Baldur's Gate - Dark Alliance II
Bully
Burnout 3 - Takedown
Champions of Norrath
Dark Cloud 2
Def Jam - Fight for NY
Devil May Cry
Devil May Cry 3 - Dante's Awakening
Disgaea - Hour of Darkness
Disgaea 2 - Cursed Memories
Dragon Ball Z - Budokai 3
Dragon Quest VIII - Journey of the Cursed King
ESPN NBA 2K5
Fight Night Round 3
Final Fantasy X
Final Fantasy XII
Giants - Citizen Kabuto
Gitaroo Man
God Hand
God of War
God of War II
Gradius V
Gran Turismo 4
Grand Theft Auto - San Andreas
Grand Theft Auto - Vice City
Grand Theft Auto III
Guilty Gear XX Accent Core Plus
Gungrave
Harvey Birdman - Attorney at Law
Hitman - Blood Money
Ico
Jak 3
Jak and Daxter - The Precursor Legacy
Jak II
Jurassic Park - Operation Genesis
Katamari Damacy
King of Fighters '98, The - Ultimate Match
Kingdom Hearts
Kingdom Hearts II - Final Mix
Klonoa 2 - Lunatea's Veil
Lara Croft Tomb Raider - Legend
LEGO Star Wars II - The Original Trilogy
Lord of the Rings, The - The Two Towers
Madden NFL 2005
Mana Khemia - Alchemists of Al-Revis
Marc Ecko's Getting Up - Contents Under Pressure
Marvel - Ultimate Alliance
Metal Gear Solid 2 - Sons of Liberty
Metal Gear Solid 3 - Snake Eater
Midnight Club 3 - DUB Edition
MLB 11 - The Show
Nickelodeon SpongeBob SquarePants - Battle for Bikini Bottom
Odin Sphere
Oni
Onimusha - Warlords
Onimusha 2 - Samurai's Destiny
Onimusha 3 - Demon Siege
Ookami
OutRun 2006 - Coast 2 Coast
PaRappa the Rapper 2
Prince of Persia - The Sands of Time
Psychonauts
Punisher, The
Puyo Puyo Fever
R-Type Final
Ratchet & Clank
Ratchet & Clank - Going Commando
Ratchet & Clank - Up Your Arsenal
Rogue Galaxy
Sega Ages 2500 Series Vol. 30 - Galaxy Force II - Special Extended Edition
Shadow of the Colossus
Shin Megami Tensei - Digital Devil Saga
Shin Megami Tensei - Digital Devil Saga 2
Shin Megami Tensei - Nocturne
Shin Megami Tensei - Persona 4
Silent Hill 2
Simpsons, The - Hit & Run
SkyGunner
Sly 2 - Band of Thieves
Sly Cooper and the Thievius Raccoonus
Soulcalibur II
Spider-Man 2
SSX 3
Star Wars - Battlefront II
Star Wars - The Force Unleashed
Tekken 5
Tom Clancy's Splinter Cell - Chaos Theory
Twisted Metal - Black
Virtua Fighter 4 - Evolution
Warriors, The
Way of the Samurai 2
X-Men Legends II - Rise of Apocalypse
XIII
Yakuza
Zone of the Enders - The 2nd Runner
```

### Sony - PlayStation Portable (PSP) - December 11, 2004

```text
Asterix & Obelix XXL 2
Castlevania - The Dracula X Chronicles
Crimson Gem Saga
Crisis Core - Final Fantasy VII
Darkstalkers Chronicle - The Chaos Tower
Daxter
Echochrome
Fat Princess - Fistful of Cake
Final Fantasy II - 20th Anniversary Edition
Final Fantasy Tactics - The War of the Lions
God of War - Chains of Olympus
God of War - Ghost of Sparta
Half-Minute Hero
Jeanne d'Arc
Legend of Heroes, The - Trails in the Sky
Legend of Heroes, The - Trails in the Sky SC (Disc 1)
Legend of Heroes, The - Trails in the Sky SC (Disc 2)
LocoRoco 2
Lumines II
Lunar - Silver Star Harmony
Mega Man - Maverick Hunter X
Mega Man - Powered Up
Metal Gear Ac!d
Metal Gear Solid - Peace Walker
Monster Hunter Freedom Unite
N Plus
PaRappa the Rapper
Patapon 2
Peggle
Persona 2 - Batsu
Phantasy Star Portable 2 Infinity
PixelJunk Monsters - Deluxe
Ratchet & Clank - Size Matters
Resistance - Retribution
Rock Band Unplugged
Shin Megami Tensei - Persona
Shin Megami Tensei - Persona 2 - Innocent Sin
Shin Megami Tensei - Persona 3 Portable
Sid Meier's Pirates!
Space Invaders Extreme
Star Ocean - Second Evolution
Tactics Ogre - Let Us Cling Together
Ultimate Ghosts'n Goblins
Valkyria Chronicles II
Virtua Tennis 3
Warhammer 40,000 - Squad Command
WipEout Pulse
Ys - The Oath in Felghana
Ys Seven
```

### The 3DO Company - 3DO - October 4, 1993

```text
Alone in the Dark
BrainDead 13
Crash 'n Burn
Dragon's Lair
Gex
Guardian War
Icebreaker
Killing Time
Lucienne's Quest
Out of This World
Return Fire
Road & Track Presents - The Need for Speed
Road Rash
Space Hulk - Vengeance of the Blood Angels
Star Control II
Star Fighter
Starblade
Super Wing Commander
Total Eclipse
Wing Commander III - Heart of the Tiger
```

## PC Games

### Engine (re-)implementations

- [devilutionX](https://github.com/diasurgical/devilutionX) - Diablo 1
- [eduke32](https://www.eduke32.com/) - Duke Nukem
- [openblack](https://github.com/openblack/openblack) - Black & White
- [OpenJKDF2](https://github.com/shinyquagsire23/OpenJKDF2/) - Dark Forces II: Jedi Knight
- [OpenMW](https://openmw.org/) - The Elder Scrolls III: Morrowind
- [OpenRA](https://github.com/OpenRA/OpenRA) - Command & Conquer: Red Alert
- [OpenTTD](https://www.openttd.org/) - Transport Tycoon Deluxe
- [VCMI](https://vcmi.eu/) - Heroes of Might and Magic III

### Port for Linux-based handhelds

[PortMaster](https://portmaster.games/games.html) for Anbernic and Powkiddy devices

- [2048](https://portmaster.games/detail.html?name=2048)
- [Aleph-One Marathon 1](https://portmaster.games/detail.html?name=alephone-marathon)
- [Cave Story (Evo)](https://portmaster.games/detail.html?name=cave.story-evo)
- [Celeste Classic](https://portmaster.games/detail.html?name=cceleste)
- [Chasm](https://portmaster.games/detail.html?name=chasm)*
- [Descent III](https://portmaster.games/detail.html?name=descent3)*
- [Downwell](https://portmaster.games/detail.html?name=downwell)*
- [Duke Nukem 3D](https://portmaster.games/detail.html?name=duke.nukem.3d)*
- [Echo Chamber](https://portmaster.games/detail.html?name=echo_chamber) - Doesn't work on muOS: Runs, but controls (other than "select") don't work
- [Fallout 1](https://portmaster.games/detail.html?name=fallout1)*
- [Fallout 2](https://portmaster.games/detail.html?name=fallout2)*
- [Gravity Circuit](https://portmaster.games/detail.html?name=gravitycircuit)*
- [Half-Life](https://portmaster.games/detail.html?name=half-life)*
- [Maldita Castilla](https://portmaster.games/detail.html?name=maldita.castilla)
- [Minetest](https://portmaster.games/detail.html?name=minetest) (aka Luanti) - Requires more than 1GB of RAM for single player
- [OpenRCT2](https://portmaster.games/detail.html?name=openrct2)*
- [Pokemon Reborn](https://portmaster.games/detail.html?name=reborn)*
- [Quake 1](https://portmaster.games/detail.html?name=quake)*
- [Quake 2](https://portmaster.games/detail.html?name=quake.2)*
- [Quake 3](https://portmaster.games/detail.html?name=quake3)*
- [RAWGL](https://portmaster.games/detail.html?name=rawgl)
- [Shovel Knight Treasure Trove](https://portmaster.games/detail.html?name=shovel.knight)*
- [Sonic Mania](https://portmaster.games/detail.html?name=sonic.mania)*
- [Sonic Robo Blast 2 (SRB2)](https://portmaster.games/detail.html?name=srb2)
- [Space Cadet Pinball](https://portmaster.games/detail.html?name=space.cadet.pinball)*
- [Spelunky](https://portmaster.games/detail.html?name=spelunky)
- [Stardew Valley](https://portmaster.games/detail.html?name=stardewvalley)*
- [Star Wars Jedi Knight II - Jedi Outcast](https://portmaster.games/detail.html?name=jedioutcast)
- [TMNT: Shredder's Revenge](https://portmaster.games/detail.html?name=tmntsr)*
- [Timespinner](https://portmaster.games/detail.html?name=timespinner)*
- [Ur-Quan Masters (UQM)](https://portmaster.games/detail.html?name=uqm)
- [VCMI - Heroes of Might and Magic III](https://portmaster.games/detail.html?name=vcmi)*

(`*` indicates that the port requires additional files to be installed)

#### Running steam console in Flatpak (used to download some PortMaster port files)

- [StackExchange](https://gaming.stackexchange.com/a/402182)

```bash
flatpak run com.valvesoftware.Steam "steam://open/console"
```
