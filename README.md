# Photoshop Desktop MCP Integration Workflow

> **Connect AI Agents (Claude, Cursor, Antigravity) to local standalone Adobe Photoshop installations on Windows via the Model Context Protocol (MCP).**

---

## 📌 About

This project enables AI coding assistants and autonomous agents (such as Claude Desktop, Cursor, Antigravity, and Gemini) to directly interact with and control local installations of Adobe Photoshop on Windows. By leveraging Windows COM automation (`Photoshop.Application`) and Photoshop's built-in ExtendScript engine, the MCP server provides real-time programmatic access to canvas creation, layer manipulation, typographical styling, filter adjustments, and multi-format rendering on local workstations and offline/air-gapped environments.

---

## 📖 Overview

This repository provides configuration templates, diagnostic scripts, and architecture guidance to automate local installations of **Adobe Photoshop** (including CC 2023, CC 2024, and standalone desktop releases) using the **Model Context Protocol (MCP)**.

Photoshop MCP servers communicate with Photoshop locally on Windows using:
1. **Windows COM Automation (`Photoshop.Application`)**: Local inter-process communication interface.
2. **ExtendScript Engine (`.jsx`)**: Photoshop's offline JavaScript execution environment.

Because local COM automation interfaces directly with the running desktop application process, local programmatic control functions reliably across local workstations and secure air-gapped environments.

---

## ⚡ Feature Support Matrix

| Feature | Supported Offline / Standalone? | Notes |
| :--- | :---: | :--- |
| **Document Creation & Sizing** | ✅ Yes | Canvas size, resolution/DPI, color modes (RGB/CMYK/Lab) |
| **Layer & Asset Operations** | ✅ Yes | Shapes, masks, layer ordering, opacity, blend modes |
| **Typography & Text** | ✅ Yes | Adding text layers, custom fonts, styling, positioning |
| **Adjustments & Filters** | ✅ Yes | Curves, Levels, Hue/Sat, Gaussian Blur, Camera Raw |
| **Batch Exporting** | ✅ Yes | Export to PNG, JPEG, WebP, TIFF, SVG, PSD |
| **Cloud-Hosted Generative AI** | ❌ No | Requires live Adobe Creative Cloud account tokens |
| **Local Neural Filters** | ⚠️ Partial | Functions if filter weights were pre-downloaded locally |

---

## ⚠️ Desktop Execution Best Practice

When working with local Windows COM automation:
* Initiating Photoshop headlessly in the background via `/Automation -Embedding` may cause background service hosts to wait indefinitely for initial GUI window initialization.
* For optimal responsiveness and real-time visual feedback:

> **Recommended Workflow:** Launch Adobe Photoshop on your desktop before initiating MCP automation requests.

When Photoshop is running on your desktop, MCP commands attach to the active process instantly and render your designs in real-time.

---

## 🚀 Quick Setup & Configuration

### Prerequisites
* **Windows 10/11** (64-bit)
* **Adobe Photoshop** installed (e.g., Photoshop 2023 / 2024)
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

## ⚖️ Disclaimer

* **Trademarks:** Adobe, Photoshop, and Creative Cloud are registered trademarks of Adobe Inc. All product and company names are trademarks™ or registered® trademarks of their respective holders. Use of them does not imply any affiliation with or endorsement by them.
* **Independent Open-Source Tool:** This project is an independent, community-driven Model Context Protocol (MCP) interface and is neither affiliated with, maintained by, nor officially endorsed by Adobe Inc.
* **No Proprietary Binaries or Bypass Mechanisms:** This repository contains zero proprietary binaries, cracks, keygens, patched executables, or bypass mechanisms. It functions exclusively as an automation bridge communicating with locally installed software via standard, documented Microsoft Windows COM automation and Adobe ExtendScript APIs.

---

## 📄 License

MIT License. See [LICENSE](LICENSE) for details.
