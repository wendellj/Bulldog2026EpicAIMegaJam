# Mars Level - Ready to Download

You asked for **Belva Crater** OBJ mesh. I've created automated download scripts for you.

## Quick Start - Download Belva Crater

```bash
cd C:\Bulldog\Game\Content\DirectorsCut\Mars
download_belva.bat
```

This will:
1. Install conda environment (if needed)
2. Install RPP (Mars Photogrammetry Pipeline)
3. Download Belva Crater images from NASA PDS
4. Process into 3D mesh (OBJ format)
5. Save to `C:\Users\<you>\rpp_scapes\`

**Time**: ~20-45 minutes total

## Important Note

Belva Crater (sol 772) is from April 2023. If the raw images aren't fully released to PDS yet, the download might fail.

**Backup option**: I also created `download_threeforks.bat` for Three Forks sample depot (sol 653), which is more likely to work.

## Prerequisites

You need **conda** installed first:

1. Download Miniconda: https://docs.conda.io/en/latest/miniconda.html
2. Run the installer (default settings are fine)
3. Restart your terminal
4. Run the batch script

## Files in This Directory

| File | Description |
|------|-------------|
| **download_belva.bat** | Download Belva Crater mesh (sol 772) |
| **download_threeforks.bat** | Download Three Forks mesh (sol 653) - backup |
| **BELVA_VS_THREEFORKS.md** | Comparison and recommendation |
| **QUICK_START.md** | Complete workflow: mesh → Blender → Unreal → VR |
| **DOWNLOAD_INSTRUCTIONS.md** | Detailed RPP setup and troubleshooting |
| **MARS_DATA_SOURCES.md** | Research findings and NASA sources |
| **MARS_LEVEL_PLAN.md** | Overall project plan |

## After Download Completes

1. **Find the mesh**: `C:\Users\<you>\rpp_scapes\`
2. **Follow QUICK_START.md** for:
   - Importing to Blender
   - Converting to FBX
   - Importing to Unreal
   - Creating Mars material
   - Building VR level

## What You'll Get

- `terrain_mesh.obj` - 3D terrain geometry
- `terrain_mesh.mtl` - Material definitions
- `textures/*.jpg` - Texture images from actual Mars photos
- Mesh covers ~75m radius around Belva Crater rim

## Troubleshooting

**"conda: command not found"**
- Install Miniconda first (see Prerequisites above)
- Restart your terminal after installation

**"RPP processing failed"**
- Sol 772 data may not be available yet
- Try `download_threeforks.bat` instead
- Or try earlier sols: 507 (Rockytop), 0-18 (Landing Site)

**"Mesh is too large for Blender/Unreal"**
- In Blender: Add Decimate modifier (ratio 0.5)
- Reduces polygon count by 50%

**"Need help with Blender/Unreal steps"**
- See QUICK_START.md for detailed instructions
- Or ask for help with specific steps

## Questions?

- Not sure which site to download? See **BELVA_VS_THREEFORKS.md**
- Want to understand RPP better? See **DOWNLOAD_INSTRUCTIONS.md**
- Need the full workflow? See **QUICK_START.md**
- Want to know why we chose this approach? See **MARS_DATA_SOURCES.md**
