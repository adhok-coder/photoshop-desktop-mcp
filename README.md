# Photoshop Repack MCP Integration Workflow

> **Connect AI Agents (Claude, Cursor, Antigravity) to local repacked & standalone Adobe Photoshop installations on Windows via the Model Context Protocol (MCP).**

---

## 📌 About

This project enables AI coding assistants and autonomous agents (such as Claude Desktop, Cursor, Antigravity, and Gemini) to directly interact with and control local installations of Adobe Photoshop on Windows. By leveraging Windows COM automation (`Photoshop.Application`) and Photoshop's built-in ExtendScript engine, the MCP server provides real-time, offline programmatic access to canvas creation, layer manipulation, typographical styling, filter adjustments, and multi-format rendering without requiring active Adobe Creative Cloud subscription checks.

---

## 📖 Overview

This repository provides the configuration, diagnostics scripts, and setup guide to automate a local installation of **Adobe Photoshop** (including offline, repacked, and standalone builds such as v24 / CC 2023 / CC 2024) using the **Model Context Protocol (MCP)**.

Photoshop MCP servers communicate with Photoshop **entirely offline** on Windows using:
1. **Windows COM Automation (`Photoshop.Application`)**: Local inter-process communication interface.
2. **ExtendScript Engine (`.jsx`)**: Photoshop's offline JavaScript execution environment.

Because local COM automation does **not** authenticate with Adobe Creative Cloud servers, local programmatic control functions 100% without subscription checks.

---

## ⚡ What Works vs. What Doesn't

| Feature | Supported on Repack? | Notes |
| :--- | :---: | :--- |
| **Document Creation & Sizing** | ✅ Yes | Canvas size, resolution/DPI, color modes (RGB/CMYK/Lab) |
| **Layer & Asset Operations** | ✅ Yes | Shapes, masks, layer ordering, opacity, blend modes |
| **Typography & Text** | ✅ Yes | Adding text layers, custom fonts, styling, positioning |
| **Adjustments & Filters** | ✅ Yes | Curves, Levels, Hue/Sat, Gaussian Blur, Camera Raw |
| **Batch Exporting** | ✅ Yes | Export to PNG, JPEG, WebP, TIFF, SVG, PSD |
| **Adobe Firefly Generative AI** | ❌ No | Requires live Adobe Creative Cloud account tokens |
| **Online Neural Filters** | ⚠️ Partial | Only works if filter weights were pre-downloaded offline |

---

## ⚠️ The "Headless Execution" Trap (Crucial Gotcha)

In standalone or repacked Photoshop editions:
* When an external script attempts to start Photoshop headlessly in the background via `/Automation -Embedding`, the local launcher or patch intercepts the launch and displays a splash screen or home screen.
* Because no interactive desktop window is active, **the process halts indefinitely waiting for GUI interaction**.

### The Golden Rule
> **Always launch Adobe Photoshop normally on your desktop before executing automation or sending MCP requests.**

When Photoshop is running on your screen, MCP commands attach to the active process instantly and render your designs in real-time.

---

## 🚀 Quick Setup & Configuration

### Prerequisites
* **Windows 10/11** (64-bit)
* **Adobe Photoshop** installed (e.g. Photoshop 2023 / 2024)
* **Node.js & npm** (Node 18+)

### 1. Test COM Responsiveness
Run the diagnostic script to ensure your Photoshop COM interface is responsive:
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\test_photoshop_com.ps1
```

### 2. Configure Your MCP Client
Add the following block to your MCP configuration file (e.g., `mcp_config.json` for Antigravity, or `claude_desktop_config.json` for Claude Desktop):

```json
{
  "mcpServers": {
    "photoshop": {
      "command": "cmd.exe",
      "args": [
        "/d",
        "/c",
        "npx",
        "-y",
        "@alisaitteke/photoshop-mcp"
      ],
      "disabled": false
    }
  }
}
```

---

## 📂 Repository Contents

* `scripts/test_photoshop_com.ps1`: Automated PowerShell script to verify COM connectivity and query Photoshop version.
* `scripts/create_demo_canvas.ps1`: Sample script demonstrating programmatic canvas creation and text layer insertion.
* `config/mcp_config.example.json`: Sample configuration file for MCP clients.

---

## 💡 Example AI Prompts

Once configured, instruct your AI assistant in natural language:

* *"Create a 1080x1080 RGB document titled 'Sale Banner'. Add a dark navy background, bold white title 'SPECIAL OFFER', an orange CTA button at the bottom, and export as PNG."*
* *"Duplicate the current layer, apply a 2px Gaussian Blur, increase the contrast with Curves, and export to WebP at 85% quality."*

---

## 📄 License

MIT License. See [LICENSE](LICENSE) for details.
