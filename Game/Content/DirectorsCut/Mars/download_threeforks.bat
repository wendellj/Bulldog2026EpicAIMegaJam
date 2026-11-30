@echo off
REM Download and process Three Forks site (sol 653) - Mars Sample Depot
REM This is the historic first sample depot on another world!

echo ========================================
echo Mars Three Forks Site Mesh Download
echo ========================================
echo.
echo Location: Three Forks sample depot
echo Sol: 653 (December 21, 2022)
echo Features: First Mars sample depot, delta base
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
echo Step 4: Processing Three Forks site (sol 653)...
echo This will:
echo   - Download raw NAVCAM images from NASA PDS
echo   - Process stereo pairs with COLMAP
echo   - Generate 3D terrain mesh (OBJ format)
echo   - Create textures and materials
echo.
echo Expected time: 10-30 minutes depending on your CPU
echo.

rpp run --site 653-653 --camera NAVCAM --rover_id m20
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: RPP processing failed
    echo Check error messages above
    pause
    exit /b 1
)

echo.
echo ========================================
echo SUCCESS! Mesh generated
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
