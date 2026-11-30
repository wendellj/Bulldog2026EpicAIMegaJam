# Mars Surface Level - Implementation Plan

## Overview
Creating a VR level set on the Mars surface using NASA stereographic imagery from recent Mars rover missions.

## Data Source
- **Source**: NASA Mars rover stereographic images
- **Processing**: Convert stereo imagery to 3D mesh (FBX format)
- **Location**: TBD - need to identify specific rover mission/dataset

## Workflow

### Phase 1: Data Acquisition
1. Download NASA stereographic image pairs
2. Identify coordinate system and scale metadata

### Phase 2: Processing Setup (IN PROGRESS)
**Status**: About to install Docker for image processing

**Processing pipeline options:**
- NASA Ames Stereo Pipeline (ASP) - photogrammetry tool for planetary data
- MeshLab - mesh processing/cleanup
- Blender - final mesh optimization and FBX export

**Docker approach:**
- Use containerized NASA ASP to avoid dependency conflicts
- Process stereo pairs → point cloud → mesh → FBX

### Phase 3: Unreal Integration
1. Import FBX mesh to `/Game/DirectorsCut/Mars/Meshes/`
2. Create Mars surface material (red-orange coloring, rocky texture)
3. Set up lighting (orange-tinted skylight for Mars atmosphere)
4. Build level `L_Mars` at `/Game/DirectorsCut/Levels/`

### Phase 4: VR Setup
- Use `BP_VRPawn_ISDK` for hand tracking
- Scale terrain appropriately for VR comfort
- Add navigation boundaries

## Technical Notes

### NASA Resources
- Mars 2020 Perseverance: https://mars.nasa.gov/mars2020/multimedia/raw-images/
- Curiosity Rover: https://mars.nasa.gov/msl/multimedia/raw-images/
- PDS Imaging Node: https://pds-imaging.jpl.nasa.gov/

### Docker Container
- NASA ASP GitHub: https://github.com/NeoGeographyToolkit/StereoPipeline
- Docker image: `nasaames/stereopipeline`

### Mesh Processing Commands (TBD)
```bash
# Example ASP workflow
stereo left.jpg right.jpg output/result
point2mesh output/result-PC.tif output/mesh.obj
# Then convert OBJ → FBX in Blender
```

## Next Steps
1. Install Docker Desktop for Windows
2. Pull NASA ASP Docker image
3. Download sample stereo pair for testing
4. Process test mesh
5. Import to Unreal and verify scale/quality

## Status Update (2026-11-23)

**Research Complete!** Found two viable approaches:

### Fast Path: Pre-Processed NASA Meshes ✓ (RECOMMENDED)
- NASA provides ready-to-use OBJ terrain meshes
- Bundle: `mars2020_navcam_ops_mesh`
- No processing required, download and convert to FBX
- Coverage: Feb 2021 - May 2025 (ongoing)

### Custom Path: RPP Processing Tool ✓
- Mars Photogrammetry Preprocessing Pipeline (Python)
- Automatically downloads from PDS and generates meshes
- Example sites: Rockytop (461-464), Landing Site (0-18)
- Processing time: 10 minutes - 3 hours depending on site

**Documentation Created**:
- `MARS_DATA_SOURCES.md` - Detailed source information
- `QUICK_START.md` - Fast path workflow
- `DOWNLOAD_INSTRUCTIONS.md` - Download and RPP setup

**Next Action**: Choose a site and download mesh (see DOWNLOAD_INSTRUCTIONS.md)

## Implementation Checklist
- [x] Research data sources
- [x] Document download methods
- [ ] Install RPP OR download pre-processed mesh
- [ ] Convert OBJ to FBX in Blender
- [ ] Import FBX to Unreal
- [ ] Create Mars surface material
- [ ] Build L_Mars level with lighting
- [ ] Add BP_VRPawn_ISDK
- [ ] VR testing
