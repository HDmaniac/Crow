@echo off

set "shortcutPath=%__CD__:~,-1%"
echo(Working Directory : %shortcutPath%
cd /d "%shortcutPath%" 
setlocal enableDelayedExpansion

REM

:: Find and rename a file that starts with "ES_JPAGO_SDP" and has a .pdf extension
for %%F in ("%folder%ES_JPAGO_SDP_*.pdf") do (
    set "sourceFile=%%~dpnF"
    set "destinationFile=!sourceFile:ES_JPAGO_SDP=SUMA 2023!"

    :: Rename the file
    ren "%%F" "SUMA 2023.pdf"
)

:: Process each .xls file in the folder with (2023) in the filename
for %%F in ("%folder%*(2023)*.xls") do (
    set "sourceFile=%%~dpnF"

    :: Replace (2023) with (2024) in the filename
    set "destinationFile=!sourceFile:(2023)=(2024)!"

    :: Copy the file using copy with full paths to preserve file extension
    copy "%%F" "!destinationFile!.xls"

    :: Introduce a delay before opening the new file
    timeout /t 2 /nobreak >nul

    :: Open the new file
    start "" "!destinationFile!.xls"
)

endlocal