# Sourced Assets - 2026 Epic AI MegaJam

**Project:** Directors Cut VR
**Team:** Bulldog2026EpicAIMegaJam
**Submission Date:** November 15, 2026

Per MegaJam Rule 15(c), the following third-party assets are used in this submission:

## Third-Party Art Assets

| Asset | Source | License | URL |
|-------|--------|---------|-----|
| Space Station Kit | Kenney | CC0 1.0 | https://kenney.nl/assets/space-station-kit |
| City Kit Industrial 2.0 | Kenney | CC0 1.0 | https://kenney.nl/assets/city-kit-industrial |
| UI Audio Pack | Kenney | CC0 1.0 | https://kenney.nl/assets/ui-audio |
| Modular SciFi MegaKit | Quaternius | CC0 1.0 | https://quaternius.com |
| OCR-A Font | Matthew Skala | CC0 / OFL | https://github.com/google/fonts/tree/main/ofl/ocr |
| Desert Western Cliff | Quixel Megascans / Fab | Fab Standard License | https://www.fab.com (free) |
| Military Duckboard Wood | Quixel Megascans / Fab | Fab Standard License | https://www.fab.com (free) |
| LPGenericPropsSet06 | UE Marketplace | Marketplace EULA | https://unrealengine.com/marketplace/en-US/product/lpgenericpropsset06 |

## Team-Created Assets

| Asset | Creator | Notes |
|-------|---------|-------|
| CliffPath Level | Rob | Cliff rock-dodge level, falling rocks, audio, hiker meshes |
| CanyonBridge (beam, slat) | ln37 | Bridge FBX meshes |
| TheFall Level | Team | Nakatomi tower, LA panorama |
| CarHop Level | Team | Car platforms, jump mechanics |

## Engine Plugins

| Plugin | Provider | License | Notes |
|--------|----------|---------|-------|
| Meta XR SDK | Meta Platforms, Inc. | Meta Platform License | Hand tracking, passthrough |
| Meta XR Interaction SDK (ISDK) | Meta Platforms, Inc. | Meta Platform License | Poke/grab interactions |
| UnrealMCPython/GenOrca | zenoengine | Apache-2.0 | Blueprint automation |

## AI Tools Used

| Tool | Provider | Usage |
|------|----------|-------|
| Claude Code (Opus 4.5) | Anthropic | Blueprint automation, level design, C++ scaffolding, documentation, project management |
| GenOrca/UnrealMCPython MCP | zenoengine | Unreal Editor automation via MCP (actor spawning, materials, Blueprint graph construction) |
| metavr MCP | Meta | Meta Quest documentation search, device management, Perfetto performance tracing |
| Discord MCP | iqai | Team standup automation, devlog channel posting |
| Aura | tryaura.dev | AI teammate for Unreal Engine development |
| Hyper3D Rodin | Hyper3D | AI 3D model generation (text-to-3D, image-to-3D) with FBX/GLB export |
| Tripo AI / Meshy AI | Tripo/Meshy | 3D model generation prompts prepared (for control panel props) |

## Asset Locations in Project

```
Content/ThirdParty/
├── GrandCanyonRocks/         # Canyon/cliff meshes (Fab/Megascans)
└── LPGenericPropsSet06/      # Street props, buildings (UE Marketplace)

Content/ColdStart/Audio/      # Kenney UI Audio (CC0)
Content/DirectorsCut/         # Team-created levels and assets
```

## License Compliance

All CC0 assets are public domain and require no attribution, but we include attribution for transparency.

Meta SDK plugins are used under their standard distribution license for Meta Quest development.

UnrealMCPython is Apache-2.0 licensed, allowing commercial use with attribution.

---

*Document created for MegaJam submission compliance*
