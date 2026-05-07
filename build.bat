@echo off
REM Build script for DPI Engine on Windows with MinGW
REM This bypasses CMake and uses g++ directly

echo Building DPI Engine...
g++ -std=c++17 -O2 -I include -o dpi_engine.exe ^
    src/dpi_mt.cpp ^
    src/pcap_reader.cpp ^
    src/packet_parser.cpp ^
    src/sni_extractor.cpp ^
    src/types.cpp

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Build successful! Created dpi_engine.exe
    echo.
    echo To run the program:
    echo   dpi_engine.exe test_dpi.pcap output.pcap
) else (
    echo Build failed with errors above.
    exit /b 1
)
