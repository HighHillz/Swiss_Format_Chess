#!/bin/bash

# Navigate to project root
cd "$(dirname "$0")/.."

# Build and run using make if available, otherwise manual compilation
if command -v make &> /dev/null
then
    echo "Building using Makefile..."
    make && ./swiss_management
else
    echo "Makefile failed or make not found. Compiling manually..."
    mkdir -p build
    g++ -std=c++17 -Iinclude source/*.cpp -o swiss_management
    if [ $? -eq 0 ]; then
        ./swiss_management
    fi
fi
