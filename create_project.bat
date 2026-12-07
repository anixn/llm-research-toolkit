@echo off
setlocal EnableExtensions DisableDelayedExpansion

rem Create the new project beside this toolkit.
for %%I in ("%~dp0.") do set "SOURCE_DIR=%%~fI"
for %%I in ("%~dp0..") do set "PARENT_DIR=%%~fI"

echo Research Project Setup
echo ----------------------
echo The project will be created beside this toolkit in:
echo %PARENT_DIR%
echo.

set /p "PROJECT_NAME=Enter project folder name (no spaces): "

if not defined PROJECT_NAME (
    echo.
    echo ERROR: Project folder name cannot be empty.
    exit /b 1
)

rem Validate the name without allowing path separators or shell metacharacters.
powershell -NoProfile -Command "$n = $env:PROJECT_NAME; if ($n -eq '.' -or $n -eq '..' -or $n.EndsWith('.') -or $n -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$' -or $n -match '^(CON|PRN|AUX|NUL|COM[1-9\u00B9\u00B2\u00B3]|LPT[1-9\u00B9\u00B2\u00B3])(\.|$)') { exit 1 }"
if errorlevel 1 (
    echo.
    echo ERROR: Use only letters, numbers, hyphens, underscores, and periods.
    echo        The name must start with a letter or number and contain no spaces.
    echo        Reserved Windows device names such as CON, COM1, or LPT1 are not allowed.
    exit /b 1
)

set "PROJECT_DIR=%PARENT_DIR%\%PROJECT_NAME%"
set "STANDARDS_DIR=%PROJECT_DIR%\00_project-info\standards"
set "AGENTS_FILE=%PROJECT_DIR%\AGENTS.md"

if exist "%PROJECT_DIR%" (
    echo.
    echo ERROR: A file or folder named "%PROJECT_NAME%" already exists.
    echo        Nothing was changed. Choose a new project name.
    exit /b 1
)

mkdir "%PROJECT_DIR%"
if errorlevel 1 (
    echo.
    echo ERROR: Could not create "%PROJECT_DIR%".
    exit /b 1
)

mkdir "%STANDARDS_DIR%"
if errorlevel 1 (
    echo.
    echo ERROR: Could not create "%STANDARDS_DIR%".
    exit /b 1
)

rem Copy the toolkit, excluding this setup script, the toolkit agent router,
rem dated audit records, local tooling metadata, and cache files. The project
rem receives its own AGENTS.md below.
robocopy "%SOURCE_DIR%" "%STANDARDS_DIR%" /E /XD ".git" "__pycache__" ".audits" /XF "%~nx0" "AGENTS.md" "*.pyc" "AUDIT-*.md" ".gitignore" /R:1 /W:1
set "ROBOCOPY_CODE=%ERRORLEVEL%"

if %ROBOCOPY_CODE% GEQ 8 (
    echo.
    echo ERROR: Toolkit copy failed with Robocopy exit code %ROBOCOPY_CODE%.
    exit /b 1
)

rem Create the project-root agent router. This is the file that makes the
rem standards discoverable at the start of every session.
(
    echo # Project rules
    echo.
    echo Mandatory standards live in `00_project-info/standards/`.
    echo.
    echo Before acting on a task, read the matching standard:
    echo.
    echo - Project structure, naming, runs, and handover: `00_project-info/standards/WORKFLOW.md`
    echo - Manuscript, report, proposal, response, or any text: `00_project-info/standards/WRITING.md`
    echo - Figure, map, or diagram: `00_project-info/standards/FIGURES.md`
    echo - Literature, novelty, or validation: `00_project-info/standards/PRIOR_ART.md`
    echo - Verification, fact audit, or claim ledger: `00_project-info/standards/VERIFICATION.md`
    echo.
    echo These rules are mandatory. If a request conflicts with a standard, stop and ask before changing files.
    echo.
    echo Non-negotiables:
    echo.
    echo - Follow the numbered project structure. Do not create parallel top-level folders.
    echo - Do not invent references, results, methods, or numerical findings.
    echo - Do not hand-edit exported figures.
    echo - Use the required north arrow asset for every map.
    echo - Verify numbers, names, and sources; keep the claim ledger.
    echo - Run the relevant final checklist: W10 for text, F8 for figures, V4 for claims.
    echo.
    echo The standards are the source of truth. This file only routes the agent to them.
) > "%AGENTS_FILE%"
if not exist "%AGENTS_FILE%" (
    echo.
    echo ERROR: Could not create AGENTS.md in the project root.
    exit /b 1
)

echo.
echo Project created successfully:
echo   %PROJECT_DIR%
echo.
echo Frozen toolkit copied to:
echo   %STANDARDS_DIR%
echo.
echo Project-root agent router created:
echo   %AGENTS_FILE%
echo.
echo Next: create README.md, PROJECT_STATUS.md, and RUN_SUMMARY.md
echo in the project root using the templates in WORKFLOW.md.
echo When data are first processed, also create 01_data\DATA_DICTIONARY.md.

exit /b 0
