# macOS

## Initial setup

- [Install NVM on macOS](./javascript.md#install-nvm-on-macos)
- [Install Ruby on macOS](./ruby.md#install-ruby-on-macos)

```bash
# n.b. svn is needed to install the font-source-code-pro cask
brew install \
    bash \
    coreutils \
    curl \
    htop \
    jq \
    nmap \
    svn \
    tmux \
    watch \
    wget \
    vim

# Fonts
# n.b. the homebrew/cask-fonts tap was deprecated in 2024; the fonts moved into homebrew/cask
brew install \
  --cask font-source-code-pro \
  font-droid-sans-mono-nerd-font \
  font-inconsolata \
  font-ubuntu

# Change shell to Bash
echo '/opt/homebrew/bin/bash' | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/bash
```

Install these applications:

- [Alacritty](https://github.com/alacritty/alacritty)
- [Cursor](https://cursor.com/)
- [Flameshot](https://flameshot.org) (Paid alternative to [Monosnap](https://monosnap.ai/))
- [Kap](https://github.com/wulkano/Kap) - Screen recorder
- [Karabiner Elements](https://karabiner-elements.pqrs.org/)
- [Rectangle](https://rectangleapp.com/) (Paid version: [Hookshot](https://hookshot.app/))
- [SketchyBar](https://github.com/FelixKratz/SketchyBar) - Status bar
- [skhd](https://github.com/asmvik/skhd)
- [superwhisper](https://superwhisper.com/)
- [Visual Studio Code](https://code.visualstudio.com/)
- [Yabai](https://github.com/asmvik/yabai) - Tiling window manager

```bash
brew install --appdir ~/Applications/ --no-quarantine alacritty flameshot karabiner-elements rectangle
```

Add CLI launcher scripts:

`~/.local/bin/alacritty`

```bash
#!/usr/bin/env bash
open --new ~/Applications/Alacritty.app --args $@
```

`~/.local/bin/code`

```bash
#!/usr/bin/env bash
open --new -a 'Visual Studio Code' --args $@
```

[Enable font smoothing](https://pezcoder.medium.com/how-i-migrated-from-iterm-to-alacritty-c50a04705f95#fa82):

```bash
defaults write -g CGFontRenderingFontSmoothingDisabled -bool NO
defaults -currentHost write -globalDomain AppleFontSmoothing -int 2
```

[Show all files in the Finder](https://macpaw.com/how-to/access-opt-folder-on-mac)

```bash
defaults write com.apple.finder AppleShowAllFiles YES
killall Finder
```

## Keyboard Shortcuts

[All shortcuts](https://support.apple.com/en-ca/102650)

Meta keys:

- Command ⌘
- Shift ⇧
- Option (Alt) ⌥
- Control (Ctrl) ⌃
- Caps Lock ⇪
- Fn

| Key combination       | Description                                                                                                        |
| --------------------- | ------------------------------------------------------------------------------------------------------------------ |
| Control Command Space | Open [Emoji Viewer](https://support.apple.com/en-ca/guide/mac-help/mchlp1560/mac)                                  |
| Command Shift .       | [Show hidden files](https://osxdaily.com/2009/02/25/show-hidden-files-in-os-x/)                                    |
| Command n             | New window                                                                                                         |
| Control Command q     | Lock screen                                                                                                        |
| /                     | [Go to a directory](https://support.apple.com/en-ca/guide/mac-help/mchlp1236/mac) when focussed on a Finder window |

Rebind these shortcuts in System Settings > Keyboard > Shortcuts > Mission Control:

| Key combination | Description                         |
| --------------- | ----------------------------------- |
| F3              | Mission Control                     |
| ⌘ ←             | Mission Control: Move left a space  |
| ⌘ →             | Mission Control: Move right a space |

Add a "Paste and Match Style" shortcut in System Settings > Keyboards > Shortcuts > App Shortcuts

| Field             | Value                 |
| ----------------- | --------------------- |
| Application       | All Applications      |
| Menu Title        | Paste and Match Style |
| Keyboard Shortcut | `⇧⌘V`                 |

## Customizations

- [ChangeMenuBarColor](https://github.com/igorkulman/ChangeMenuBarColor)
- [HazeOver](https://hazeover.com/) - Dim inactive windows

### Reduce menu (top bar) transparency

1. Navigate to: Accessibility > Display > Display (tab)
1. Enable: Reduce transparency

### Dock show/hide

- [uBar](https://ubarapp.com/) - Dock alternative
- [How to hide the dock](https://apple.stackexchange.com/a/298826)

```bash
# Hide Dock
defaults write com.apple.dock autohide -bool true && killall Dock
defaults write com.apple.dock autohide-delay -float 1000 && killall Dock
defaults write com.apple.dock no-bouncing -bool TRUE && killall Dock

# Show Dock
defaults write com.apple.dock autohide -bool false && killall Dock
defaults delete com.apple.dock autohide-delay && killall Dock
defaults write com.apple.dock no-bouncing -bool FALSE && killall Dock
```

### Disable Dictation

1. Open "System Settings"
1. Search for "Keyboard"
1. Set "Dictation" > "Shortcut" to "Press 🎤"

### Disable "Click wallpaper to reveal desktop"

1. Open "System Settings"
1. Search for "Stage Manager"
1. Set "Click wallpaper to reveal desktop" to "Only in Stage Manager"

### Disable CMD+h from hiding windows

- [StackOverflow](https://superuser.com/a/1354665)
- [@andornaut/dotfiles](https://github.com/andornaut/dotfiles/blob/main/root/%24HOME/.config/karabiner/assets/complex_modifications/disable_command_h.json)

1. Install [Karabiner-elements](https://karabiner-elements.pqrs.org/)
1. Import and enable the [Prevent unintended command-h hide window (rev 2)](https://ke-complex-modifications.pqrs.org/#disable_cmd_h_hide_window) "complex modification rule"

### Open Alacritty with CMD+Enter

- [@andornaut/dotfiles](https://github.com/andornaut/dotfiles/blob/main/root/%24HOME/.config/karabiner/assets/complex_modifications/open_alacritty.json)

```json
{
  "description": "CMD+Enter opens Alacritty",
  "manipulators": [
    {
      "from": {
        "key_code": "return_or_enter",
        "modifiers": { "mandatory": ["command"] }
      },
      "to": [{ "shell_command": "open -n -a 'Alacritty.app'" }],
      "type": "basic"
    }
  ]
}
```

### Show dotfiles / hidden files in Finder

1. Open Terminal
1. Run

   ```bash
   defaults write com.apple.finder AppleShowAllFiles YES
   killall Finder
   ```

## KVM

1. System Preferences -> Energy Saver -> Power Adapter
1. Enable: "Enable Power Nap while plugged into a power adapter"

### Fix USB audio devices (Elgato Wave:3) failing after KVM switch

Some USB audio devices, such as the Elgato Wave:3, fail to re-initialize properly when switching back to macOS via a KVM.
The device appears in input lists, but transmits no audio until physically replugged.

This can be worked around by restarting [Elgato Wave Link](https://www.elgato.com/ca/en/s/wave-link-app) upon device connection using [Hammerspoon](https://www.hammerspoon.org/).

1. Install Hammerspoon:

```bash
brew install --cask hammerspoon
```

1. Configure the watcher script:

Add the following to your `~/.hammerspoon/init.lua`. Note: Update `WAVE3_VENDOR_ID` and `WAVE3_PRODUCT_ID` for your specific device. You can find these by running `system_profiler SPUSBDataType`.

```lua
-- Required in /etc/sudoers.d/coreaudiod to allow passwordless coreaudiod restart:
-- ${USER} ALL=(ALL) NOPASSWD: /usr/bin/killall coreaudiod

-- Required to resolve apps by display name (e.g. "Elgato Wave Link") when macOS registers them under a different internal name
hs.application.enableSpotlightForNameSearches(true)

local POLLING_INTERVAL = 1
local POLLING_TIMEOUT = 20
local USB_SETTLE_DELAY = 3
local WAVE3_DEVICE_NAME = "Elgato Wave:3"
local WAVE3_PRODUCT_ID = 112
local WAVE3_VENDOR_ID = 4057
local WAVELINK_APP = "Elgato Wave Link"
local WAVELINK_PROCESS = "WaveLinkMacOS"
local WAVELINK_VIRTUAL_DEVICE_NAME = "Wave Link MicrophoneFX"

local function info(title, informativeText)
    if informativeText then
        print(title .. ": " .. informativeText)
    else
        print(title)
    end
    hs.notify.new({
        title = title,
        informativeText = informativeText,
    }):send()
end

local function warn(title, informativeText)
    info("⚠️ " .. title, informativeText)
end

-- Polls every POLLING_INTERVAL seconds until `condition()` returns a truthy value or POLLING_TIMEOUT is reached.
-- Calls `onSuccess(result)` on success, `onFailure()` on timeout.
local function poll(condition, onSuccess, onFailure)
    local elapsed = 0
    local poller
    poller = hs.timer.doEvery(POLLING_INTERVAL, function()
        elapsed = elapsed + POLLING_INTERVAL
        local result = condition()
        if result then
            poller:stop()
            onSuccess(result)
        elseif elapsed >= POLLING_TIMEOUT then
            poller:stop()
            onFailure()
        end
    end)
end

local isRestarting = false

local function isWaveLinkReady()
    local hw = hs.audiodevice.findInputByName(WAVE3_DEVICE_NAME)
    local virtual = hs.audiodevice.findInputByName(WAVELINK_VIRTUAL_DEVICE_NAME)
    local hwFound = hw ~= nil
    local hwInUse = hwFound and hw:inUse()
    local virtualFound = virtual ~= nil

    print(string.format("isWaveLinkReady: hw=%s, hwInUse=%s, virtual=%s",
        tostring(hwFound), tostring(hwInUse), tostring(virtualFound)))

    return hwFound and hwInUse and virtualFound
end

local function restartWaveLink(allowCoreAudioRestart)
    if isRestarting then
        print("Already restarting, ignoring duplicate trigger")
        return
    end
    isRestarting = true

    print("Stopping " .. WAVELINK_APP)
    hs.execute("killall " .. WAVELINK_PROCESS, true)

    poll(
        function() return not hs.application.find(WAVELINK_PROCESS) end,
        function()
            -- open -n forces a new instance, ensuring the app opens with a window rather than resuming a windowless state
            hs.execute("open -n -a '" .. WAVELINK_APP .. "'", true)
            print("Launched " .. WAVELINK_APP)

            poll(
                isWaveLinkReady,
                function()
                    isRestarting = false
                    info(WAVE3_DEVICE_NAME .. " is now available")
                end,
                function()
                    if allowCoreAudioRestart then
                        hs.execute("sudo /usr/bin/killall coreaudiod", true)
                        warn("Restarted coreaudiod",
                            WAVE3_DEVICE_NAME .. " was not ready after " .. POLLING_TIMEOUT .. "s")
                        isRestarting = false
                        restartWaveLink(false)
                    else
                        isRestarting = false
                        warn(WAVE3_DEVICE_NAME .. " unavailable",
                            WAVE3_DEVICE_NAME .. " was not ready even after restarting coreaudiod")
                    end
                end
            )
        end,
        function()
            isRestarting = false
            warn("Failed to stop " .. WAVELINK_APP,
                WAVELINK_PROCESS .. " did not exit after " .. POLLING_TIMEOUT .. "s")
        end
    )
end

local function usbDeviceCallback(data)
    if not data then return end

    if (data.eventType == "added") and (data.vendorID == WAVE3_VENDOR_ID) and (data.productID == WAVE3_PRODUCT_ID) then
        info("Detected " .. WAVE3_DEVICE_NAME, "Waiting for USB to settle...")

        hs.timer.doAfter(USB_SETTLE_DELAY, function()
            restartWaveLink(true)
        end)
    end
end

local wave3Watcher = hs.usb.watcher.new(usbDeviceCallback)
wave3Watcher:start()

local prevVirtualPresent = hs.audiodevice.findInputByName(WAVELINK_VIRTUAL_DEVICE_NAME) ~= nil
hs.audiodevice.watcher.setCallback(function(event)
    if event == "dev#" then
        local nowPresent = hs.audiodevice.findInputByName(WAVELINK_VIRTUAL_DEVICE_NAME) ~= nil
        if nowPresent ~= prevVirtualPresent then
            print(WAVELINK_VIRTUAL_DEVICE_NAME .. (nowPresent and " added" or " removed"))
            prevVirtualPresent = nowPresent
        end
    end
end)
hs.audiodevice.watcher.start()
```

### Fix flakiness using DisplaySwitch

Use [display_switch](https://github.com/haimgel/display-switch) to workaround flaky KVM switching.

```bash
$ cat ~/Library/Preferences/display-switch.ini
# Logs are in:
# $ tail -F ~/Library/Logs/display-switch/display-switch.log
# USB Devices:
# * 14b0:011e StarTech.com Ltd. USB 3.0 4 Port HUB
# * 1532:0e03 1532 Razer Kiyo
# The Genesys is the KVM. It is not added/removed when switching ports, so we must use another device such as the StarTech hub.
usb_device = "1532:0e03"
on_usb_connect = "DisplayPort1"
#on_usb_disconnect = "DisplayPort1"

$ launchctl load ~/Library/LaunchAgents/dev.haim.display-switch.daemon.plist

# Unload with:
# $ launchctl unload ~/Library/LaunchAgents/dev.haim.display-switch.daemon.plist
```

- [Linux support](https://github.com/haimgel/display-switch/pull/22)

```bash
sudo apt install libudev-dev i2c-tools
sudo usermod ${USER} -aG i2c

# Save config to:
# ~/.config/display-switch/display-switch.ini
```

## Troubleshooting

### Increase maxfiles

- [Blog](https://docs.riak.com/riak/kv/latest/using/performance/open-files-limit/index.html#mac-os-x-el-capitan)
- [Facebook Watchman](https://facebook.github.io/watchman/docs/install.html#installing-on-os-x-via-homebrew)
- [StackOverflow](https://apple.stackexchange.com/a/366319)

n.b. `ulimit` takes a single limit, so `ulimit -n 65536 104857` sets both the soft and hard limit to 65536 and discards the second number without an error. Set them separately.

```bash
$ echo 'ulimit -S -n 65536' >> ~/.bashrc
$ echo 'ulimit -H -n 104857' >> ~/.bashrc

$ cat <<-END >> /etc/sysctl.conf
kern.maxfiles=10485760
kern.maxfilesperproc=104857
END
```

### Bypass macOS app installation restrictions

- [gon - CLI library for macOS Notarization](https://github.com/mitchellh/gon)

```bash
xattr -d com.apple.quarantine /Applications/...app
```

### Fix OpenSSL errors

- [Bundler SSL Guide](https://bundler.io/guides/rubygems_tls_ssl_troubleshooting_guide.html#troubleshooting-certificate-errors)

```bash
curl -Lks 'https://raw.githubusercontent.com/rubygems/ruby-ssl-check/master/check.rb' | ruby
brew info openssl
sudo cp /usr/local/etc/openssl\@1.1/cert.pem  /opt/local/etc/openssl/cert.pem
```

### Reinstall xcode

```bash
# Get Xcode version
xcode-select  --version

# Re-install Xcode CLI tools
sudo rm -rf /Library/Developer/CommandLineTools
sudo xcode-select --install
```

### Remove RODE Connect virtual audio devices

After installing [RODE Connect](https://rode.com/software/rode-connect) - in order to upgrade RODE NT-USB Mini drivers - 3 new virtual audio devices are installed. To remove them:

1. Navigate to: `Macintosh HD > Library > Audio > Plug-ins > HAL`
2. Delete the "RODE ..." folder

### Prevent Google Meet from changing the input device volume level

1. Run `open -a 'Audio MIDI Setup'`
1. Click the "+" icon in the bottom-right
1. Click "Create Aggregate Device"
1. Add only your input device, eg. "RODE NT-USB Mini"
1. Option/Alt+click the sound icon in the macOS taskbar
1. Select the newly created Aggregate Device as the default input device

### Restart audio system

- [StackOverflow](https://superuser.com/a/1656587)

```bash
sudo launchctl kickstart -kp system/com.apple.audio.coreaudiod
```

### External monitor flickers

- [MacRumors](https://forums.macrumors.com/threads/variable-refresh-rate-freesync-gsync-flicker.2320463/)
- [Reddit](https://www.reddit.com/r/MacOS/comments/qg9qki/updated_to_monterey_monitor_is_flickering_help/)

If your monitor supports Variable Refresh Rate (VRR), such as AMD FreeSync or nVidia Gsync,
then VRR will be enabled in System Preferences > Displays, which may cause flickering.
Even if disabled manually, rebooting or disconnecting/reconnecting the monitor will re-enable
the setting.

Workaround: Disable VRR in your monitor's OSD.
