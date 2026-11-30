# How to Download Mars Terrain Meshes - Step by Step

## Important Distinction
We need **Mars TERRAIN meshes** (the ground surface), NOT the Perseverance rover 3D model.

NASA provides pre-processed terrain meshes in the `mars2020_navcam_ops_mesh` bundle.

## Direct Download Method (When Archive is Accessible)

### Step 1: Access the PDS Archive

The mesh files are stored at:
```
https://planetarydata.jpl.nasa.gov/img/data/mars2020/mars2020_navcam_ops_mesh/data/
```

Navigate through the directory structure:
- `/sol/XXXXX/` - Mars day number (e.g., sol 00461 for Rockytop site)
- Look for files ending in `.obj` and `.mtl`

### Step 2: Download Required Files

For each terrain mesh you need:
- `*.obj` file - The 3D mesh geometry
- `*.mtl` file - Material definitions (optional)
- `*.jpg` or `*.png` texture files (if referenced in MTL)

Save all files to: `C:/Bulldog/Game/Content/DirectorsCut/Mars/SourceMeshes/Sol_XXXXX/`

## Alternative: Use RPP to Process Custom Sites

If the PDS archive structure is difficult to navigate, use the **RPP tool** which automates everything:

### Installation

```bash
# Create conda environment
conda create -n rpp python=3.11
conda activate rpp

# Install RPP from GitHub
pip install git+https://github.com/ctate7163/RPP.git

# Verify installation
rpp --help
```

### Process a Site

```bash
# Example: Process landing site (sols 0-18)
rpp run --site 0-18 --camera NAVCAM --rover_id m20

# Example: Process Rockytop site (sols 461-464)
rpp run --site 461-464 --camera NAVCAM --rover_id m20

# Results saved to: ~/rpp_scapes/ (or C:\Users\<username>\rpp_scapes\ on Windows)
```

### What RPP Does Automatically

1. **Downloads raw stereo images** from PDS archive
2. **Processes images** with COLMAP photogrammetry
3. **Generates 3D mesh** in OBJ format
4. **Creates textures** and materials
5. **Exports results** ready for 3D software

### Expected Output

After processing, find in `~/rpp_scapes/<site_name>/`:
- `terrain_mesh.obj` - Main terrain mesh
- `terrain_mesh.mtl` - Material file
- `textures/*.jpg` - Texture images
- `colmap_sparse/` - Point cloud data
- `metadata.json` - Processing information

## Recommended Sites to Try

Based on RPP documentation and Perseverance mission highlights:

| Site Name | Sol Range | Why Interesting |
|-----------|-----------|----------------|
| Landing Site | 0-18 | First location, well-documented, relatively flat |
| Rockytop | 461-464 | Example in RPP docs, varied terrain |
| Belva Crater | ~430-470 | Crater rim, dramatic elevation changes |
| Jezero Delta | 700-800 | River delta deposits, layered rocks |
| Three Forks | 400-430 | Multiple geological features |

## Processing Time Estimates

- **Landing Site (sols 0-18)**: ~10-20 minutes (fewer images)
- **Rockytop (sols 461-464)**: ~30-60 minutes (moderate complexity)
- **Large sites (20+ sols)**: 1-3 hours (many images, large area)

Times depend on your CPU. Processing is single-threaded for some steps, multi-threaded for others.

## Troubleshooting RPP

**Error: "PDS download failed"**
- Check internet connection
- PDS servers may be temporarily down
- Try a different sol range

**Error: "COLMAP reconstruction failed"**
- This site may not have enough overlap between images
- Try a different sol range
- Check that NAVCAM images exist for those sols

**Error: "Missing dependencies"**
- RPP requires: Python 3.10+, COLMAP, OpenCV
- On Windows, may need Visual C++ redistributables
- Check RPP GitHub issues for platform-specific fixes

**Output mesh is too large for Unreal**
- Decimate mesh in Blender: Modifier > Decimate > Ratio = 0.5 (50% reduction)
- Or use a smaller sol range

**Mesh has holes or artifacts**
- Some areas may not have good stereo coverage
- Try adjacent sols for better coverage
- Use mesh repair tools in Blender: Edit Mode > Mesh > Clean Up

## Next Step After Download

Once you have the OBJ file, follow the **Quick Start Guide** in `QUICK_START.md` to:
1. Import to Blender
2. Convert to FBX
3. Import to Unreal Engine
4. Create Mars material
5. Build VR level

## Useful Links

- PDS Mars 2020 Archive: https://pds-imaging.jpl.nasa.gov/volumes/mars2020.html
- RPP GitHub: https://github.com/ctate7163/RPP
- RPP Documentation: https://github.com/ctate7163/RPP/blob/main/README.md
- Perseverance Mission Updates: https://mars.nasa.gov/mars2020/mission/status/
- Mars Map (find interesting locations): https://mars.nasa.gov/maps/location/?mission=M20
