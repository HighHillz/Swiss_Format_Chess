# Swiss Format Chess Tournament

An advanced, command-line based tournament management system built with C++17 to orchestrate chess tournaments using the Swiss pairing system. This application loads player databases, generates round-by-round pairings, balances color allocations, handles byes, calculates standard tie-breakers (Buchholz and Sonneborn-Berger), and exports final standings.

![Latest Version](https://img.shields.io/badge/Latest%20Version-1.2.0-blue.svg)
![Status](https://img.shields.io/badge/Status-Inctive-yellow.svg)


## 🌟 Features

### 1. CSV-Based Player Data Management
* **Flexible CSV Ingestion**: Loads participating player profiles and initial seedings directly from standard `.csv` files.
* **Standings Export**: Writes the final ranked tournament leaderboard back to a specified CSV output file.
* **Error Verification**: Validates file existence and formatting to prevent application crashes and data loss.

### 2. Swiss Matchmaking Engine
* **Balanced Pairing Algorithm**: Matches players with similar scores across rounds, preventing duplicate pairings.
* **Color Balance Tracker**: Automatically records piece color history (White vs. Black) to ensure balanced color assignments.
* **Bye Assignment**: Detects odd player counts and awards a bye (1.0 point reward) to the lowest-ranked eligible player.

### 3. Dynamic Round & Tie-Breaker Execution
* **Interactive Results Input**: Allows manual entry of round outcomes (Wins, Losses, Draws) to dynamically update cumulative scores.
* **Buchholz System**: Computes the sum of all opponents' scores for each player to resolve score ties.
* **Sonneborn-Berger System**: Calculates the secondary tie-breaker metric based on opponents' scores in wins and draws.

### 4. Console Interface & Cross-Platform Support
* **Menu-Driven CLI**: Provides clean terminal menus for importing databases, executing matches, and viewing real-time standings.
* **Visual Color Coding**: Utilizes ANSI color outputs (cyan, yellow, red, green) for enhanced command line readability.
* **Cross-Platform Compatibility**: Fully compatible with Linux, macOS, and Windows build environments.

## 🚀 How to Run

This is a C++17 application. You need a modern C++ compiler (such as `g++` or `clang++`) installed on your system to compile and execute it.

It is recommended to run Swiss Format Chess Tournament using one of the following methods:

### Option A: Running via Makefile (Easiest)
Open a terminal in the project directory and run the following command to build and start the program automatically:
```bash
make run
```
To clean build artifacts, run `make clean`.

### Option B: Compiling Manually with g++
If you do not have `make` installed, compile all source files manually using g++:
```bash
g++ -Wall -Wextra -std=c++17 -Iinclude source/*.cpp -o swiss_management
./swiss_management
```