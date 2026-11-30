# Mars Terrain Data Sources - Research Summary

## Key Finding: NASA Already Provides Pre-Processed Meshes!

**Best Option**: NASA PDS provides ready-to-use 3D terrain meshes in OBJ format from Perseverance's Navigation Cameras.

## Primary Data Source

### mars2020_navcam_ops_mesh Bundle

**What it is**: Pre-processed 3D terrain meshes generated from Perseverance rover stereo navigation camera images.

**Format**: OBJ (Wavefront Object) - can be imported directly into Blender, then exported as FBX for Unreal.

**Coverage**: February 2021 - May 2025 (ongoing updates)

**Access Points**:
- Main bundle: https://pds-imaging.jpl.nasa.gov/volumes/mars2020.html
- Direct data access: https://planetarydata.jpl.nasa.gov/img/data/mars2020/mars2020_navcam_ops_mesh/
- PDS Collection view: https://pds.nasa.gov/ds-view/pds/viewCollection.jsp?identifier=urn:nasa:pds:mars2020_navcam_ops_mesh:data
- DOI: 10.17189/yvkm-rx37

**Bundle Contents**:
- Terrain mesh OBJ files organized by sol (Mars day)
- Each mesh represents ~75m radius around rover position
- Includes texture coordinates and vertex normals

## Alternative: Process Raw Stereo Images

If we need a specific location not in the mesh bundle, we can process raw stereo pairs ourselves.

### mars2020_navcam_ops_stereo Bundle

**What it is**: Stereo image pairs from Perseverance Navigation Cameras (42.4 cm baseline).

**Format**: PDS4 IMG format (binary image with embedded metadata).

**Access**: https://pds-imaging.jpl.nasa.gov/volumes/mars2020.html

### Processing Tools

**Option 1: RPP (Mars Photogrammetry Preprocessing Pipeline)**
- GitHub: https://github.com/ctate7163/RPP
- **Recommended**: Automates download from PDS and processes to 3D mesh
- Requirements: Python 3.10+, conda environment
- Output: COLMAP projects, OBJ meshes, depth maps, panoramas
- Example sites available: Rockytop (sols 461-464), Belva, Threeforks

**Option 2: NASA Ames Stereo Pipeline (ASP)**
- Docker: `nasaames/stereopipeline`
- Manual workflow: stereo → point cloud → mesh
- More flexible but requires more expertise

## Specific Example Sites

From RPP documentation, known good sites for terrain generation:

| Site Name | Sol Range | Location | Features |
|-----------|-----------|----------|----------|
| Rockytop | 461-464 | Jezero Crater | Example site in RPP docs |
| Belva | TBD | Jezero Crater | Named location |
| Threeforks | TBD | Jezero Crater | Southern area |
| Landing Site | 0-18 | Jezero Crater | First location, well-documented |

## Recommended Workflow

### Fast Path (Use Pre-Processed Meshes)
1. Browse mars2020_navcam_ops_mesh collection
2. Download an interesting OBJ file (look for areas with varied terrain)
3. Import OBJ to Blender
4. Export as FBX with proper scale (Mars rover NavCam meshes are in meters)
5. Import FBX to Unreal

### Custom Path (Process Specific Site)
1. Install RPP via conda
2. Run `rpp run --site <sol_range> --camera NAVCAM`
3. Wait for automatic PDS download and processing
4. Export resulting mesh to FBX
5. Import to Unreal

## Next Steps

**Decision Point**: Which path to take?

**Fast Path Pros**:
- No processing needed
- NASA-validated meshes
- Immediate download
- Can start building level today

**Fast Path Cons**:
- Limited to available sols
- May not include the most dramatic terrain
- Mesh quality predetermined by NASA pipeline

**Custom Path Pros**:
- Can choose specific dramatic terrain
- Control over mesh quality/resolution
- Can combine multiple sites

**Custom Path Cons**:
- Requires Python setup (RPP)
- Processing time (minutes to hours depending on site)
- More technical complexity

**Recommendation**: Start with Fast Path to get a working Mars level quickly, then explore Custom Path if we want specific terrain features.

## Sources

- [Mars 2020 Online Data Bundles](https://pds-imaging.jpl.nasa.gov/volumes/mars2020.html)
- [Mars Photogrammetry Preprocessing Pipeline (RPP)](https://github.com/ctate7163/RPP)
- [PDS Mars 2020 Archive Overview](https://pds-geosciences.wustl.edu/m2020/urn-nasa-pds-mars2020_mission/document/mars2020_overview.pdf)
- [Mastcam-Z Data Portal](https://mastcamz.asu.edu/)
- [PDS Imaging Node](https://pds-imaging.jpl.nasa.gov/)
