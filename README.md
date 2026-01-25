# Chess Matchmaking (Swiss Format)
## What is it?
A cross-platform terminal based C++ tool for managing chess tournaments held using the Swiss format. It is capable of handling players, matchmaking, tracking scores, and calculating Buchholz and Sonneborn-Berger tie-break points.  

## Stats

![Version](https://img.shields.io/badge/Version-1.2.0-blue.svg)
![Status](https://img.shields.io/badge/Status-Completed-green.svg)

## File Structure
```bash
📂Swiss Format Manager
 ┣ 📂 data
 ┃  ┣ 📄 players.csv           # Contains all player data
 ┃  ┗ 📄 standings.csv         # Stores final standings
 ┣ 📂 include                  # Contains all header files
 ┣ 📂 scripts                  
 ┃  ┗ 📄 compiler.py           # Compiles all C++ files and runs the exe file if needed
 ┣ 📂 source 
 ┃  ┣ 📄 main.cpp              # Main driver file
 ┃  ┣ 📄 csvreader.cpp         # Connects the tool with the csv file (read and write)
 ┃  ┣ 📄 players.cpp           # Defines a player object
 ┃  ┣ 📄 matchmaking.cpp       # Contains the main matchmaking algorithm
 ┃  ┣ 📄 round.cpp             # Responsible for starting the round, setting results and going to the next round
 ┃  ┣ 📄 tournament.cpp        # Application that connects all units together to make the project 
 ┃  ┗ 📄 console_utils.cpp     # A list of console utility functions for better UX
 ┣ 📄 Makefile                # Platform-agnostic build system
 ┣ 📄 CHANGELOG.md             # Version history
 ┗ 📄 README.md                # You’re looking at it 😎 (Current version details)
```


# How to Run
- Ensure a C++ compiler (like `g++`) and `make` are installed.

### Using Make (Recommended)
This project includes a platform-agnostic `Makefile` that works on multiple platforms.

#### Linux / macOS
Open your terminal and run:
```bash
# To build the project
make

# To run the application
make run

# To clean build artifacts
make clean
```

#### Windows
You can use **MinGW** or **MSYS2**. In your terminal (Command Prompt, PowerShell, or Git Bash):
```bash
# To build the project
make

# To run the application
make run

# To clean build artifacts
make clean
```
> [!NOTE]
> If `make` is not recognized on Windows, you might need to use `mingw32-make`.

### Manual Compilation
Alternatively, you can use the provided scripts in the `scripts/` directory:

#### Linux / macOS
```bash
./scripts/run.sh
```

#### Windows
Double-click `scripts/run.bat` or run in terminal:
```bash
scripts/run.bat
```

#### Python (Cross-platform)
```bash
python scripts/compiler.py
```

## Inspiration
I recently took part in a casual chess tournament that used the Swiss system for matchmaking. The organizers were using a digital tool to track player scores and match progress — it was clean, minimal, and super efficient.

That got me curious.<br>
👉 How does the Swiss format actually work?<br>
👉 What kind of logic powers the matchmaking?<br>
👉 Could I build a tool like that myself?<br>

So I decided to explore the entire system from scratch — understanding the rules, structure, and pairing logic. This project is the result of that deep dive.<br>

My goal? To create a lightweight, beginner-friendly Swiss Tournament Manager that works for:
- 🏆 Serious tournament tracking
- 🏡 Casual home games with friends and family

Whether you're a chess enthusiast or just organizing a fun event, I hope this tool makes your tournament experience smoother and smarter. ♟️💻
