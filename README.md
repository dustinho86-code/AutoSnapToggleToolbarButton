# AutoSnapToggle - 3ds Max Toolbar Button

A toolbar macroscript for **Autodesk 3ds Max** that automatically switches between **2D** and **2.5D** snap modes based on your active viewport type.

- **Perspective / Camera view** → `3D Snap`
- **Top / Front / Left / Orthographic view** → `2.5D Snap`

Implemented using **event-driven callbacks** (`#viewportActivate`) — no polling timer, zero CPU overhead when idle.

---

## Installation

### Step 1 — Run the MZP installer

The `.mzp` file **is** the installer. There are two ways to run it:

**Method A: Drag & Drop (easiest)**
1. Open 3ds Max
2. Drag `AutoSnapToggle.mzp` from Windows Explorer directly onto the **3ds Max viewport**
3. The installer runs automatically and shows a confirmation dialog

**Method B: MAXScript menu**
1. In 3ds Max, go to **MAXScript > Run Script...**
2. Browse to `AutoSnapToggle.mzp` and click Open

---

### Step 2 — Add the button to a toolbar

After installation, the button lives in **Customize User Interface**:

1. Go to **Customize > Customize User Interface...**
2. Click the **Toolbars** tab
3. In the **Category** dropdown, select **"Custom Tools"**
4. Find **"Toggle Auto Snaps by Viewport Type"** in the list
5. **Drag it** onto any existing toolbar (or create a new one)

---

### Step 3 — Use it

- **Click once** → Button turns ON (stays pressed) — auto-snap is now active
  - Click into a **Perspective or Camera** viewport → snap switches to `3D`
  - Click into any **orthographic** viewport (Top/Front/Left/etc.) → snap switches to `2.5D`
- **Click again** → Button turns OFF — snap mode stays at whatever it last was

---

## What gets installed

| Destination | File |
|---|---|
| `[MaxRoot]\scripts\Startup\` | `AutoSnapToggle_Startup.ms` — loads at every Max startup |
| `[MaxRoot]\usermacros\` | `Custom Tools-AutoSnapToggleToolbarButton.mcr` — the toolbar button |
| `[UserIcons]\` | `AutoSnapToggle_16i/24i/16a/24a.bmp` — button icons |

> **[MaxRoot]** is typically `C:\Program Files\Autodesk\3ds Max 2026\`
> **[UserIcons]** is `C:\Users\<user>\AppData\Local\Autodesk\3dsMax\2026 - 64bit\ENU\usericons\`

---

## Uninstall

Delete the 3 files/folders listed above, then restart 3ds Max.

---

## Project Structure

```
AutoSnapToggleToolbarButton/
├── AutoSnapToggle_Startup.ms                    ← Core logic (event-driven callbacks)
├── Custom Tools-AutoSnapToggleToolbarButton.mcr ← Toolbar macroscript
├── AutoSnapToggle_Install.ms                    ← MZP installer entry point
├── AutoSnapToggle_16i.bmp                       ← 16×16 icon (normal state)
├── AutoSnapToggle_24i.bmp                       ← 24×24 icon (normal state)
├── AutoSnapToggle_16a.bmp                       ← 16×16 icon (active/highlighted)
├── AutoSnapToggle_24a.bmp                       ← 24×24 icon (active/highlighted)
├── create_icons.py                              ← Python icon generator (dev tool)
├── build_mzp.ps1                                ← MZP package builder (dev tool)
└── AutoSnapToggle.mzp                           ← Final installable package ✓
```

---

## Rebuilding the package (developers only)

Only needed if you modify the source scripts.

**Prerequisites:** Python 3.x with Pillow — `pip install Pillow`

```powershell
cd d:\project\AutoSnapToggleToolbarButton
python create_icons.py          # regenerate BMP icons
.\build_mzp.ps1                 # repackage into AutoSnapToggle.mzp
```

---

## Troubleshooting

**"Type error: Call needs function or class, got: undefined" on click**
- The startup script wasn't loaded. Re-install with the `.mzp` to ensure it's placed in `scripts\Startup\`.

**Button shows text "Auto Snaps" instead of an icon**
- Icon files are missing from `[MaxRoot]\UI_ln\Icons\AutoSnapToggle\`
- Re-install the `.mzp` package.

**Snap mode doesn't change when switching viewports**
- The button must be in the **ON (pressed)** state first.
- Check the MAXScript Listener (`F11`) for error messages.
