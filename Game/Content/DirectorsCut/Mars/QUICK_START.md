# Mars Level Quick Start Guide

## Goal
Get a Mars terrain mesh into Unreal Engine as fast as possible.

## Step 1: Get the Mesh (Two Options)

### Option A: Use Pre-Processed NASA Mesh (RECOMMENDED - Fastest)

1. **Browse available meshes**:
   - Go to: https://planetarydata.jpl.nasa.gov/img/data/mars2020/mars2020_navcam_ops_mesh/data/
   - Navigate to a sol directory (Mars day number)
   - Look for `*.obj` files

2. **Or use PDS Archive Explorer** (requires JavaScript):
   - Go to: https://pds-imaging.jpl.nasa.gov/beta/archive-explorer?mission=mars_2020
   - Filter by: Navigation Cameras, Mesh products
   - Download OBJ file

3. **Download the OBJ and MTL files** to: `C:/Bulldog/Game/Content/DirectorsCut/Mars/SourceMeshes/`

### Option B: Process Custom Site with RPP

```bash
# Install RPP
conda create -n rpp python=3.11
conda activate rpp
pip install git+https://github.com/ctate7163/RPP.git

# Process a site (example: landing site, sols 0-18)
rpp run --site 0-18 --camera NAVCAM

# Output will be in: ~/rpp_scapes/
# Look for the OBJ mesh file in the results directory
```

## Step 2: Convert OBJ to FBX in Blender

1. **Open Blender** (download from https://www.blender.org if needed)

2. **Import OBJ**:
   - File > Import > Wavefront (.obj)
   - Select the downloaded OBJ file
   - Click Import

3. **Check Scale**:
   - NASA meshes are typically in meters
   - Select the mesh object
   - Check dimensions in Properties panel (N key)
   - If needed, scale appropriately (Unreal uses centimeters, 1m = 100cm)

4. **Export FBX**:
   - File > Export > FBX (.fbx)
   - Settings:
     - Scale: 100 (convert meters to centimeters for Unreal)
     - Apply Scalings: FBX All
     - Forward: -Z Forward
     - Up: Y Up
     - Apply Unit: Yes
     - Apply Transform: Yes
   - Export to: `C:/Bulldog/Game/Content/DirectorsCut/Mars/Meshes/Mars_Terrain_Sol_XXX.fbx`

## Step 3: Import to Unreal Engine

**Using UnrealMCPython**:

```bash
# From project root
python unreal_helper.py
```

```python
from unreal_helper import asset, exec_python

# Import FBX
result = asset('import_asset',
              file_path='C:/Bulldog/Game/Content/DirectorsCut/Mars/Meshes/Mars_Terrain_Sol_XXX.fbx',
              destination_path='/Game/DirectorsCut/Mars/Meshes')
```

**Or manually in Unreal Editor**:
1. Open Unreal Editor with `C:\Bulldog\Game\LaunchEditor.bat`
2. Content Browser > DirectorsCut > Mars > Meshes
3. Right-click > Import to /Game/DirectorsCut/Mars/Meshes/
4. Select the FBX file
5. Import settings:
   - Transform > Import Translation: (0, 0, 0)
   - Transform > Import Rotation: (0, 0, 0)
   - Transform > Import Uniform Scale: 1.0
   - Mesh > Auto Generate Collision: Yes
   - Material > Import Materials: Yes
   - Click Import

## Step 4: Create Mars Material

**Using MCP**:

```python
from unreal_helper import material, exec_python

# Create basic Mars material
result = material('create_material',
                 material_path='/Game/DirectorsCut/Mars/Materials/M_MarsSurface',
                 base_color=(0.7, 0.3, 0.2))  # Reddish-orange Mars color
```

## Step 5: Create Mars Level

```python
from unreal_helper import level, actor

# Create new level
level('create_level', level_path='/Game/DirectorsCut/Levels/L_Mars')

# Spawn terrain mesh
actor('spawn_from_class',
     class_path='/Script/Engine.StaticMeshActor',
     location=(0, 0, 0),
     rotation=(0, 0, 0))

# (Then manually set the mesh and material in the editor)
```

## Step 6: Set Up VR

1. Drag `BP_VRPawn_ISDK` from `/Game/DirectorsCut/Blueprints/` into the level
2. Place at a good viewing position above the terrain
3. Add SkyLight (tinted orange for Mars atmosphere)
4. Add DirectionalLight (angled low for dramatic shadows)

## Expected Timeline

- **Fast Path** (pre-processed mesh): 30-60 minutes
- **Custom Path** (RPP processing): 2-4 hours

## Troubleshooting

**Can't find OBJ files in PDS archive?**
- The archive structure can be complex
- Use the PDS Archive Explorer web interface instead
- Or use RPP which handles downloads automatically

**Mesh is wrong scale in Unreal?**
- NASA meshes are in meters, Unreal uses centimeters
- In Blender export, ensure Scale = 100
- Or adjust in Unreal: select mesh > Details > Transform > Scale = (100, 100, 100)

**Mesh looks flat/boring?**
- Try a different sol with more varied terrain
- Look for sols when rover was near cliffs, rocks, or crater edges
- Check mission logs: https://mars.nasa.gov/mars2020/mission/status/

**Material looks wrong?**
- Mars surface color: RGB (179, 77, 51) or HSV (12°, 72%, 70%)
- Add roughness (0.8-0.9 for dusty surface)
- Consider adding a subtle normal map for dust texture

## Next Steps After Basic Mars Level Works

- Add multiple terrain sections from different sols
- Create Mars sky dome material
- Add particle effects (dust devils, dust settling)
- Add interactive elements (rock sampling, rover interaction)
- Implement teleportation between different Mars locations
