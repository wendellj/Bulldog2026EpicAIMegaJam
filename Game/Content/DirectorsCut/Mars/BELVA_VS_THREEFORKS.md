# Belva Crater vs Three Forks - Which to Download?

You asked for Belva Crater, but there's an important consideration:

## The Problem with Belva

**Belva Crater** (sol 772, April 2023) is NOT in the pre-processed mesh archive, which only goes up to sol 658. We need to process it from raw images using RPP.

**Risk**: Sol 772 raw images may not be fully released to PDS yet, or may fail processing.

## The Safe Alternative: Three Forks

**Three Forks** (sol 653, December 2022) is:
- ✓ Within the processed mesh archive range
- ✓ Historic sample depot site (first Mars sample depot!)
- ✓ At base of Jezero Delta (dramatic terrain)
- ✓ More likely to process successfully

## Comparison Table

| Feature | Belva Crater (sol 772) | Three Forks (sol 653) |
|---------|------------------------|----------------------|
| **Date** | April 22, 2023 | December 21, 2022 |
| **Description** | 0.6-mile crater rim with steep layers | First Mars sample depot, delta base |
| **In Mesh Archive** | ❌ No | ✓ Possibly |
| **Processing Risk** | ⚠️ Higher (recent data) | ✓ Lower (older, stable) |
| **Visual Interest** | ⭐⭐⭐⭐⭐ Crater view | ⭐⭐⭐⭐ Delta terrain |
| **Scientific Importance** | ⭐⭐⭐⭐ Sedimentary layers | ⭐⭐⭐⭐⭐ Sample depot |

## Recommendation

**Try Belva first** (since you specifically asked for it), **with Three Forks as backup** if Belva processing fails.

## Scripts Created

Both batch scripts are ready to use:

1. **`download_belva.bat`** - Process Belva Crater (sol 772)
   - Higher risk but more dramatic terrain
   - Run this first if you want Belva

2. **`download_threeforks.bat`** - Process Three Forks (sol 653)
   - Safer backup option
   - Historic sample depot site

## How to Run

```bash
# Option A: Try Belva first
cd C:\Bulldog\Game\Content\DirectorsCut\Mars
download_belva.bat

# If Belva fails, try Three Forks:
download_threeforks.bat
```

## Prerequisites

You need **conda** (Miniconda or Anaconda) installed:
- Download: https://docs.conda.io/en/latest/miniconda.html
- Install, then restart your terminal
- Run the batch script

## Expected Timeline

- **Conda setup**: 5 minutes (first time only)
- **RPP download**: 1-2 minutes
- **PDS image download**: 5-10 minutes
- **Mesh processing**: 10-30 minutes
- **Total**: ~20-45 minutes

## Output Location

Processed meshes will be in:
```
C:\Users\<your-username>\rpp_scapes\
```

Look for subdirectories named after the site, containing:
- `terrain_mesh.obj`
- `terrain_mesh.mtl`
- `textures\*.jpg`

## Next Steps After Processing

1. Import OBJ to Blender
2. Export as FBX (scale = 100 for Unreal centimeters)
3. Import to Unreal Engine
4. Create Mars material (reddish-orange)
5. Build VR level

See **QUICK_START.md** for detailed instructions on steps 1-5.

## If Both Fail

Alternative sites with known good data:
- **Rockytop** (sol 507) - rocky hilltop with lake deposits
- **Landing Site** (sol 0-18) - first location, well-documented
- **Jezero Delta Front** (sols 406-500) - dramatic delta climb

Create custom batch script:
```bash
rpp run --site 507-507 --camera NAVCAM --rover_id m20
```
