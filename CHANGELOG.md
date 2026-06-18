# Changelog

All notable changes to this project will be noted here.  

## Version 1

### [1.2.0] - 25 Jan 2026

Introduced cross-platform compatibility, allowing the application to build and execute seamlessly across different operating systems. Also improved the CLI user feedback loop by ensuring that the program explicitly prints an "Exiting..." message to the console when the user chooses to terminate the program from the main menu.

### [1.1.1] - 24 July 2025

Resolved key input and state management bugs within active rounds. Specifically, it corrected a flaw that allowed a match's status to be set multiple times within the same round, ensuring score calculations remain accurate. Additionally, the update added strict input validation to prevent the program from receiving invalid table or match numbers that did not exist in the current setup.

### [1.1.0] - 24 July 2025

Introduced significant enhancements to matchmaking visibility and tie-breaker accuracy. It integrated the Sonneborn-Berger scoring system as a secondary tie-breaker metric, ensuring that both final leaderboard standings and imported/exported CSV datasets account for these scores. Additionally, color assignment tracking was introduced during the matchmaking process, and the match listing layout was reorganized into a clean tabular structure that explicitly displays the piece color (White or Black) allocated to each player.

### [1.0.0] - 13 Jul 2025

The initial release of the project established the core foundations of the command-line chess tournament coordinator. It introduced an interactive menu-driven interface to steer the entire tournament lifecycle, featuring terminal color coding to make error messages, headers, and system status updates easily readable. Using this interface, tournament managers can seamlessly load player records and registration seedings from a local CSV database.

Once the data is ingested, the application manages the tournament rounds using a Swiss-format matchmaking engine that dynamically pairs competitors with comparable scores while ensuring no two players face each other twice. During each round, organizers can manually record match outcomes (wins, losses, or draws) to update the tournament state. After rounds are completed, the system calculates standings and allows directors to review the leaderboard directly on-screen or export the final ranked results back into a CSV file.

