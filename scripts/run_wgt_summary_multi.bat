@ECHO OFF

REM ============================================================================
REM  Wgt-Report-Summary - Example 2: append several reports explicitly.
REM
REM  Run the script once per report, all pointing at the SAME output file with
REM  --options out_append,out_reportfile_stats. Each run appends its rows, so you
REM  end up with one combined CSV across all reports.
REM
REM  REPORT_FILE_1 / REPORT_FILE_2 / REPORT_FILE_3 are the reports to append.
REM  Each can be a relative path (a file in the current folder) or an absolute
REM  path. OUTPUT_FILENAME is where the combined CSV is written (relative or
REM  absolute). Keep each path inside the quotes - required if it has spaces.
REM  Edit these to match your real files.
REM
REM  SCRIPT_PATH points to run_wgt_summary.py. In this repo the script lives
REM  under src\, so SCRIPT_PATH is "..\src\run_wgt_summary.py". A release build
REM  (build.sh / build.bat) copies this wrapper into dist\ and rewrites
REM  SCRIPT_PATH to "run_wgt_summary.py" (the .py sits next to the wrapper).
REM ============================================================================

REM ---- Most important: the reports to append. --------------------------------
REM  Each is a relative path (a file in the current folder) or an absolute path.
REM  Keep each path inside the quotes - required if it has spaces.
set "REPORT_FILE_1=Weight_Report_DE.htm"
set "REPORT_FILE_2=Weight_Report_FR.htm"
set "REPORT_FILE_3=Weight_Report_UK.htm"

REM ---- Other settings. ------------------------------------------------------
set "OUTPUT_FILENAME=Weight_Summary.csv"
set "SCRIPT_PATH=..\src\run_wgt_summary.py"

echo Combined summary will be written to: "%OUTPUT_FILENAME%"

REM Start from a clean output file.
if exist "%OUTPUT_FILENAME%" del "%OUTPUT_FILENAME%"

python "%SCRIPT_PATH%" --file "%REPORT_FILE_1%" --out "%OUTPUT_FILENAME%" --options out_append,out_reportfile_stats
if errorlevel 1 (
    echo FAILED while processing "%REPORT_FILE_1%"
    pause
    exit /b 1
)

python "%SCRIPT_PATH%" --file "%REPORT_FILE_2%" --out "%OUTPUT_FILENAME%" --options out_append,out_reportfile_stats
if errorlevel 1 (
    echo FAILED while processing "%REPORT_FILE_2%"
    pause
    exit /b 1
)

python "%SCRIPT_PATH%" --file "%REPORT_FILE_3%" --out "%OUTPUT_FILENAME%" --options out_append,out_reportfile_stats
if errorlevel 1 (
    echo FAILED while processing "%REPORT_FILE_3%"
    pause
    exit /b 1
)

echo Done. Combined summary written to: "%OUTPUT_FILENAME%"
