# 🌸 Dark Sakura Theme for DankMaterialShell & Niri

A refined **Dark Sakura（夜樱 / 暗色樱花）** theme designed for [DankMaterialShell (DMS)](https://github.com/AvengeMedia/DankMaterialShell) and the [Niri](https://github.com/YaLTeR/niri) scrollable-tiling Wayland compositor.

---

## 🎨 Color Palette

### 🌙 Dark Theme (夜樱)

| Role | Color | Hex Code | Preview / Description |
| :--- | :--- | :--- | :--- |
| **Primary** | Sakura Bloom Pink | `#FF8FA3` | 主强调色（按钮、激活状态、高光） |
| **Primary Container** | Deep Plum Wine | `#5E1D36` | 主容器背景（高对比度） |
| **Secondary** | Twilight Lilac | `#D8A4CA` | 次要强调色（标签、次级滑块） |
| **Surface** | Midnight Plum | `#161118` | 窗口与面板表面基色 |
| **Background** | Obsidian Dusk | `#120D14` | 最底层背景与桌面基色 |
| **Surface Text** | Petal Snow | `#FAEDF3` | 主文本与高亮图标 |
| **Variant Text** | Mist Heather | `#D8C2CD` | 次级与辅助说明文本 |
| **Outline** | Dusky Rose Outline | `#634759` | 边框与分割线 |
| **Error** | Cherry Crimson | `#FF5470` | 错误与危险提示 |
| **Warning** | Golden Blossom Honey | `#F6C177` | 警告提示 |
| **Info** | Ethereal Wisteria | `#CAA6DF` | 信息与引导提示 |

---

## ✨ Features

- **🌸 Harmonious Material 3 Palette**: Tailored tonal spot scheme with delicate contrast and deep midnight undertones.
- **🪟 Niri Window Overrides**:
  - Gorgeous **Sakura Blossom gradient focus-ring** (`#FF8FA3` → `#D8A4CA`).
  - Warm ambient drop shadows with subtle plum glow.
  - Matching tab-indicator gradient and window insert preview hints.
- **⚡ Hot Reload Compatible**: Instantly updates across DMS and Niri via IPC.
- **☀️ Includes Light Theme**: Companion *Sakura Blossom Light* palette for daytime use.

---

## 🚀 Quick Installation

### Option 1: Automatic Installer

```bash
git clone https://github.com/Spike-Zz7/dms-theme-dark-sakura.git
cd dms-theme-dark-sakura
./install.sh
```

### Option 2: Manual Installation

1. **Copy the DMS Theme**:
   ```bash
   mkdir -p ~/.config/DankMaterialShell
   cp theme_dark_sakura.json ~/.config/DankMaterialShell/theme_dark_sakura.json
   ```

2. **Configure DMS**:
   In `~/.config/DankMaterialShell/settings.json`, set:
   ```json
   {
     "currentThemeName": "custom",
     "currentThemeCategory": "custom",
     "customThemeFile": "/home/spike/.config/DankMaterialShell/theme_dark_sakura.json"
   }
   ```
   Or apply instantly via DMS CLI:
   ```bash
   dms ipc call settings set customThemeFile "$HOME/.config/DankMaterialShell/theme_dark_sakura.json"
   dms ipc call settings set currentThemeName "custom"
   dms ipc call theme dark
   ```

3. **Install Niri Overrides**:
   ```bash
   mkdir -p ~/.config/niri/dms
   cp niri/theme-override.kdl ~/.config/niri/dms/theme-override.kdl
   ```

4. **Update `~/.config/niri/config.kdl`**:
   Ensure `dms/theme-override.kdl` is included:
   ```kdl
   include "dms/colors.kdl"
   include "dms/layout.kdl"
   include "dms/theme-override.kdl"
   ```

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
