
# 🌐 Dotfiles

My personal Linux desktop configuration, including Fastfetch customization, terminal fonts, ASCII logos, wallpapers, and profile pictures.

![Desktop Preview](./preview.png)


## 📑 Table of Contents

- [Environment](#-environment-info)
- [Installation Guide](#-installation-guide)
  - [Install Nerd Fonts Symbols](#1-install-nerd-fonts-symbols)
  - [Install FiraCode Nerd Font](#2-install-firacode-nerd-font)
  - [Install Fastfetch](#3-install-and-configure-fastfetch)
  - [Configure the ASCII Logo](#4-configure-the-ascii-logo)
- [Desktop Customization](#-desktop-customization)
  - [Icon Theme](#-icon-theme)
  - [GNOME Extensions](#-gnome-extensions)
  - [Wallpapers](#-wallpapers)
- [License](#-license)

## 🖥️ Environment Info

| Component | Configuration |
|---|---|
| **Operating System** | [Ubuntu 26.04 LTS](https://ubuntu.com/download/desktop) |
| **Terminal Emulator** | [Kitty](https://sw.kovidgoyal.net/kitty/) |
| **Shell** | [Zsh](https://ohmyz.sh/) |
| **System Information Tool** | [Fastfetch](https://github.com/fastfetch-cli/fastfetch) |


## 🚀 Installation Guide

These instructions assume you are using Ubuntu and have Git, `wget`, and `unzip` available.

### 1. Install Nerd Fonts Symbols

Nerd Fonts Symbols provides additional glyphs and icons used by terminal applications and Fastfetch.

```bash
mkdir -p ~/.local/share/fonts/nerd-symbols
cd ~/.local/share/fonts/nerd-symbols

wget https://github.com/ryanoasis/nerd-fonts/releases/latest/download/NerdFontsSymbolsOnly.zip

unzip NerdFontsSymbolsOnly.zip
rm NerdFontsSymbolsOnly.zip

fc-cache -f
```

### 2. Install FiraCode Nerd Font

FiraCode Nerd Font provides programming ligatures and additional glyphs for terminal applications.

```bash
mkdir -p ~/.local/share/fonts/firacode-nerd
cd ~/.local/share/fonts/firacode-nerd

wget https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.zip

unzip FiraCode.zip
rm FiraCode.zip

fc-cache -f
```

After installation, open your terminal preferences and select **FiraCode Nerd Font** as the terminal font.

### 3. Install and Configure Fastfetch

Update your package lists and install Fastfetch:

```bash
sudo apt update
sudo apt install fastfetch
```

If the package is unavailable in your Ubuntu repositories, follow the installation instructions in the [official Fastfetch repository](https://github.com/fastfetch-cli/fastfetch).

Generate the default configuration directory and file:

```bash
fastfetch --gen-config
```

From the root directory of this repository, copy the custom configuration:

```bash
mkdir -p ~/.config/fastfetch
cp ./fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
```

Run Fastfetch to verify the configuration:

```bash
fastfetch
```

### 4. Configure the ASCII Logo

Open the Fastfetch configuration file:

```bash
nano ~/.config/fastfetch/config.jsonc
```

Locate the logo configuration and update its `source` value to point to the ASCII logo you want to use.

For example:

```jsonc
"source": "/home/YOUR_USERNAME/path/to/dotfiles/assets/ascii-logos/lain-1.txt"
```

Replace the example path with the actual absolute path to your chosen logo file.

Save the file and run Fastfetch again:

```bash
fastfetch
```


## 🎨 Desktop Customization

This section documents the themes, extensions, and visual assets used in my desktop environment.


### 🎨 Icon Theme

- **Name:** Reversal icon theme
- **Source:** [Official Download Page](https://www.gnome-look.org/p/1340791)
- **Installation:** Install the theme and select it using GNOME Tweaks.

### 🎨 Wallpaper

- **Name:** wallpaper_001.png
- **Source:** [ Get here](./wallpapers/Dracula/wallpaper_001.png)

### 🧩 GNOME Extensions

| Extension | Description | Source |
|---|---|---|
| GlideDock | A butter-smooth application dock for GNOME | [Github](https://github.com/bquangthien25-hub/GlideDock) |
| Blur my Shell | Adds a blur look to different parts of GNOME | [Gnome Extensions](https://extensions.gnome.org/extension/3193/blur-my-shell/) |
| Extension List | Manage extensions from the top panel | [Gnome Extensions](https://extensions.gnome.org/extension/3088/extension-list/) |


### 🖼️ Wallpapers

My wallpapers are organized by category inside `wallpapers/` (with previews in `assets/wallpapers/`):

* **Dracula:** Wallpapers following the Dracula color scheme.
* **Anime:** Anime-themed wallpapers.
* **Anime Minimal:** Clean and minimalist wallpapers.
* **Lain:** *Serial Experiments Lain* inspired wallpapers.


| Dracula | Anime |
| :---: | :---: |
| <a href="./wallpapers/Dracula/"><img src="./wallpapers/Dracula/wallpaper_007.png" height="200" alt="Dracula preview" /></a> | <a href="./wallpapers/Anime/"><img src="./wallpapers/Anime/wallpaper_006.png" height="200" alt="Anime preview" /></a> |

| Anime Minimal | Lain |
| :---: | :---: |
| <a href="./wallpapers/minimal%20anime%20wallpapers/"><img src="./wallpapers/minimal%20anime%20wallpapers/wallpaper_001.png" height="200" alt="Anime Minimal preview" /></a> | <a href="./wallpapers/Lain/"><img src="./wallpapers/Lain/wallpaper_002.webp" height="200" alt="Lain preview" /></a> |

**Credits:** Original authors are credited whenever applicable.


## 📝 Notes

- These dotfiles are designed for my personal Ubuntu environment.
- Some paths and settings may need to be adjusted when using a different username or directory structure.
- Back up existing configuration files before replacing them.

## 📄 License

Feel free to explore and adapt this configuration for your own Linux setup.




