import os
import subprocess
import platform

# Configuration
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.abspath(os.path.join(BASE_DIR, ".."))

SRC_DIR = os.path.join(PROJECT_ROOT, "source")
INCLUDE_DIR = os.path.join(PROJECT_ROOT, "include")
BUILD_DIR = os.path.join(PROJECT_ROOT, "build")

# Determine executable name based on OS
if platform.system() == "Windows":
    EXECUTABLE_NAME = "swiss_management.exe"
else:
    EXECUTABLE_NAME = "swiss_management"

OUTPUT_PATH = os.path.join(PROJECT_ROOT, EXECUTABLE_NAME)

# List of source files
cpp_files = [
    os.path.join(SRC_DIR, "main.cpp"),
    os.path.join(SRC_DIR, "csvreader.cpp"),
    os.path.join(SRC_DIR, "players.cpp"),
    os.path.join(SRC_DIR, "tournament.cpp"),
    os.path.join(SRC_DIR, "matchmaking.cpp"),
    os.path.join(SRC_DIR, "round.cpp"),
    os.path.join(SRC_DIR, "console_utils.cpp")
]

def compile_and_run():
    # Create build directory if it doesn't exist
    if not os.path.exists(BUILD_DIR):
        print(f"Creating build directory: {BUILD_DIR}")
        os.makedirs(BUILD_DIR)

    # Build g++ command
    compile_command = ["g++", "-std=c++17", "-I", INCLUDE_DIR] + cpp_files + ["-o", OUTPUT_PATH]

    # Compile
    print("Compiling...")
    try:
        result = subprocess.run(compile_command, capture_output=True, text=True)
        if result.returncode == 0:
            print(f"Compilation successful: {OUTPUT_PATH}")
            print("\nRunning application...\n" + "-"*40)
            
            # Execute the program
            if platform.system() == "Windows":
                subprocess.run([OUTPUT_PATH])
            else:
                subprocess.run(["./" + EXECUTABLE_NAME], cwd=PROJECT_ROOT)
        else:
            print("Compilation failed:\n")
            print(result.stderr)
    except FileNotFoundError:
        print("Error: g++ not found. Please ensure MinGW or GCC is installed and added to PATH.")

if __name__ == "__main__":
    compile_and_run() 