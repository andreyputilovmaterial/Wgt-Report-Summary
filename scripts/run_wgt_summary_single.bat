@ECHO OFF

REM ============================================================================
REM  Wgt-Report-Summary - Example 1: process a single weight report.
REM
REM  Simplest usage: run the script on one HTML report and let it write a
REM  summary CSV next to it (the CSV name is derived from the report name).
REM
REM  REPORT_FILE is the report to process: either a relative path (a file in
REM  the current folder, e.g. Weight_Report.htm) or an absolute path. Keep the
REM  whole path inside the quotes - required if the path contains spaces.
REM
REM  SCRIPT_PATH points to run_wgt_summary.py. In this repo the script lives
REM  under src\, so SCRIPT_PATH is "..\src\run_wgt_summary.py". A release build
REM  (build.sh / build.bat) copies this wrapper into dist\ and rewrites
REM  SCRIPT_PATH to "run_wgt_summary.py" (the .py sits next to the wrapper).
REM ============================================================================

REM ---- Most important: the report to process. --------------------------------
REM  A relative path (a file in the current folder) or an absolute path.
REM  Keep the whole path inside the quotes - required if the path has spaces.
set "REPORT_FILE=Weight_Report.htm"

REM ---- Other settings. ------------------------------------------------------
set "SCRIPT_PATH=..\src\run_wgt_summary.py"

echo Processing "%REPORT_FILE%" ...
python "%SCRIPT_PATH%" --file "%REPORT_FILE%"
if errorlevel 1 (
    echo FAILED while processing "%REPORT_FILE%"
    pause
    exit /b 1
)
