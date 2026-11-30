@echo off
REM Download and process Belva Crater (sol 772)
REM 0.6-mile-wide impact crater with exposed bedrock and steep sedimentary layers

echo ========================================
echo Mars Belva Crater Mesh Download
echo ========================================
echo.
echo Location: Belva Crater rim (Echo Creek outcrop)
echo Sol: 772 (April 22, 2023)
echo Size: 0.6 miles (0.9 km) wide
echo Features: Exposed bedrock, steep sedimentary layers
echo.

REM Check if conda is available
where conda >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Conda not found. Please install Miniconda or Anaconda first.
    echo Download from: https://docs.conda.io/en/latest/miniconda.html
    pause
    exit /b 1
)

echo Step 1: Creating conda environment for RPP...
call conda create -n rpp python=3.11 -y
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to create conda environment
    pause
    exit /b 1
)

echo.
echo Step 2: Activating environment...
call conda activate rpp
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to activate conda environment
    pause
    exit /b 1
)

echo.
echo Step 3: Installing RPP from GitHub...
pip install git+https://github.com/ctate7163/RPP.git
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to install RPP
    pause
    exit /b 1
)

echo.
echo Step 4: Processing Belva Crater site (sol 772)...
echo This will:
echo   - Download raw NAVCAM images from NASA PDS
echo   - Process stereo pairs with COLMAP
echo   - Generate 3D terrain mesh (OBJ format)
echo   - Create textures and materials
echo.
echo NOTE: Sol 772 is from April 2023 - this is recent data
echo Expected time: 10-30 minutes depending on your CPU
echo.

rpp run --site 772-772 --camera NAVCAM --rover_id m20
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: RPP processing failed
    echo.
    echo Possible reasons:
    echo   - Sol 772 raw images may not be fully released to PDS yet
    echo   - Network issues downloading from PDS
    echo   - Processing failed due to insufficient image overlap
    echo.
    echo Try alternative: download_threeforks.bat (sol 653)
    pause
    exit /b 1
)

echo.
echo ========================================
echo SUCCESS! Belva Crater mesh generated
echo ========================================
echo.
echo Output location: %USERPROFILE%\rpp_scapes\
echo.
echo Look for:
echo   - terrain_mesh.obj (3D mesh)
echo   - terrain_mesh.mtl (materials)
echo   - textures\ (texture images)
echo.
echo Next steps:
echo   1. Find the OBJ file in rpp_scapes
echo   2. Import to Blender
echo   3. Export as FBX (scale 100 for Unreal)
echo   4. Import to Unreal Engine
echo.

pause
