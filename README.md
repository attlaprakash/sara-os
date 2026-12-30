# SaraOS

A **custom, low-RAM, modern Wayland Linux distribution** built from source with **Buildroot (`BR2_EXTERNAL`)** — combining:

- **Exact macOS Dark Mode desktop layout, colors & feel** (top menu bar, centered floating frosted Dock, red/yellow/green traffic light buttons on the left, Spotlight Search, Sequoia/Sonoma-inspired wallpaper)
- **Windows 11-style File Explorer** (**Thunar** themed with dark Mica surfaces, rounded top tabs, breadcrumb bar, and blue left-rail indicator)
- **Windows 11-style keyboard shortcuts** (`Win+E`, `Win+S`, `Win+D`, `Win+L`, `Win+Arrows`, `Alt+F4`, `Ctrl+Shift+Esc`, `Ctrl+Alt+Del`)
- **Sara Browser + Mozilla Firefox** side by side on native Wayland

---

## Architecture & RAM Budget

| Layer | Component | Est. Idle RAM |
|---|---|---:|
| Kernel + zram | Linux `x86_64` (custom `linux.fragment`, zstd zram swap) | ~55–80 MB |
| Init & Services | `systemd`, `dbus`, `NetworkManager` | ~45–60 MB |
| Audio | `pipewire` + `wireplumber` | ~18–25 MB |
| Compositor | `labwc` 0.20.x (`wlroots` 0.20.x, traffic-light `Sara-macOS` theme) | ~55–75 MB |
| Menu Bar & Dock | Dual `waybar` (28px top menu bar + centered bottom glass dock) + `swaybg` | ~32–42 MB |
| Notifications | `mako` (macOS glass banners) | ~3–5 MB |
| **Total Idle** | **Full desktop session after boot** | **~220–290 MB** |

### Included Apps
- **Sara Browser** (`sara-browser`) — Bundles the SĀRA (సార) web app at `/usr/share/sara-browser/` with its geometric `S` brand icon, launching in a dedicated standalone dark Wayland profile. *(When a compiled native Sara Browser binary is ready, drop it at `/opt/sara-browser/sara-browser` and the launcher uses it automatically.)*
- **Mozilla Firefox** (`firefox-bin`) — Official prebuilt `linux-x86_64` Firefox running natively on Wayland (`MOZ_ENABLE_WAYLAND=1`).
- **Thunar File Explorer** (`thunar` + Xfce 4.20 libs) — Styled like **Windows 11 File Explorer** via `~/.config/gtk-3.0/gtk.css` and `thunar.xml`.
- **Foot Terminal** (`foot`), **Fuzzel Spotlight** (`fuzzel`), **Activity Monitor** (`htop`), **Screenshot Snipping** (`grim` + `slurp`), **Swaylock** (`swaylock`).

---

## Desktop Layout (macOS Dark Mode)

```text
┌─────────────────────────────────────────────────────────────────────────┐
│ ◈  Files  Sara Browser  Firefox  Terminal   [open apps]  CPU RAM WiFi ⌕ Clock ⏻ │  ← 28px translucent macOS menu bar
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│   ┌─ ● ● ● ─────── File Explorer (Win11 style) ─────────┐  ┌──────────┐ │
│   │  [Home]  [+]                                        │  │ Banner   │ │
│   │  [← → ↑] [ /home/sara ]                             │  │ (mako)   │ │
│   │  │ Desktop  │   Documents   Downloads   Pictures    │  └──────────┘ │
│   │  │ Home     │                                       │               │
│   └─────────────────────────────────────────────────────┘               │
│                                                                         │
│               ╭─────────────────────────────────────╮                   │
│               │  ▦  📁  [S]  🦊  >_  ∿  │  ⚙   ⏻   │                   │  ← Centered frosted Dock
│               ╰─────────────────────────────────────╯                   │
└─────────────────────────────────────────────────────────────────────────┘
```

- **Left traffic lights**: `#FF5F57` (Close), `#FEBC2E` (Minimize), `#28C840` (Maximize) rendered via SVG assets inside `Sara-macOS/labwc/`.
- **System accent**: macOS System Blue `#0A84FF` with frosted dark charcoal glass (`#1C1C1E`).

---

## Keyboard Shortcuts (Windows 11 Style)

| Shortcut | Action |
|---|---|
| `Win + S` / `Win + Space` | Open Spotlight Search (`fuzzel`) |
| `Win + E` | Open File Explorer (`thunar`, Win11 Dark Mica style) |
| `Win + B` | Open **Sara Browser** |
| `Win + Shift + B` | Open **Firefox** |
| `Win + T` / `Win + Enter` | Open Terminal (`foot`) |
| `Win + I` | Open Wi-Fi / quick settings (`sara-wifi`) |
| `Win + D` | Show / hide desktop (`ToggleShowDesktop`) |
| `Alt + F4` | Close focused window |
| `Win + Left` / `Right` | Snap window left / right half |
| `Win + Up` / `Down` | Maximize / unmaximize window |
| `Win + M` | Minimize window |
| `F11` | Toggle fullscreen |
| `Alt + Tab` / `Alt + Shift + Tab` | Switch windows with preview |
| `Ctrl + Shift + Esc` | Task Manager / Activity Monitor (`htop`) |
| `Ctrl + Alt + Delete` / `Win + X` | Power menu (Lock / Suspend / Logout / Reboot / Shutdown) |
| `Win + L` | Lock screen (`swaylock`) |
| `Win + Shift + S` | Snipping Tool region screenshot (`grim` + `slurp`) |
| `Print` | Full-screen screenshot |
| `Win + Shift + R` | Reload `labwc` config without rebooting |

---

## Custom Buildroot Recipes (`external/package/`)

- **Compositor & Shell:** `labwc`, `waybar`, `gtk-layer-shell`, `chrono-date`, `fuzzel`, `mako-notify`, `swaylock`, `grim`, `slurp`
- **File Manager (Xfce 4.20):** `libxfce4util`, `xfconf`, `libxfce4windowing`, `libxfce4ui`, `exo`, `thunar`
- **Browser:** `firefox-bin` (official prebuilt Mozilla `linux-x86_64` `.tar.xz`)

---

## Build, Test & Flash

### Option A — GitHub Actions (Easiest on Windows)
1. Push this repo to GitHub.
2. Go to **Actions → Build SaraOS ISO → Run workflow**.
3. Download `sara-os-x86_64-iso` from artifacts.

### Option B — WSL2 / Native Linux
Use a Linux path **without spaces** (e.g., `~/sara-os`, not `/mnt/c/...`):

```bash
sudo apt update && sudo apt install -y \
  bc build-essential bzip2 cpio curl file git gzip \
  libelf-dev libncurses-dev libssl-dev patch perl python3 \
  rsync sed tar unzip wget xz-utils xorriso dosfstools mtools zstd

./scripts/build.sh
```

Output: `output/images/sara-os-x86_64.iso` (+ `.sha256`).

### Option C — Docker
```bash
./scripts/docker-build.sh
```

### Test in QEMU
```bash
./scripts/run-qemu.sh         # BIOS boot (VirtIO-GPU)
./scripts/run-qemu.sh uefi    # UEFI boot (requires ovmf)
```

### Flash to USB
- **Windows:** Rufus (**DD Image** mode) or Balena Etcher
- **Linux/macOS:** `sudo dd if=output/images/sara-os-x86_64.iso of=/dev/sdX bs=4M status=progress oflag=sync`

Live login credentials: user `sara`, password `sara` (auto-logs in on `tty1`).
