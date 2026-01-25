#include "../include/console_utils.h"

#ifdef _WIN32
#include <windows.h>
#else
#include <cstdio>
#endif

Console::Console() {}

void Console::setColour(int colourCode) {
#ifdef _WIN32
  SetConsoleTextAttribute(GetStdHandle(STD_OUTPUT_HANDLE), colourCode);
#else
  // ANSI escape codes for basic console colors (very simplified mapping)
  // Note: This is an approximation of Windows color codes
  const char *ansiCode = "\033[0m"; // Default
  switch (colourCode) {
  case 10:
    ansiCode = "\033[1;32m";
    break; // Green
  case 12:
    ansiCode = "\033[1;31m";
    break; // Red
  case 14:
    ansiCode = "\033[1;33m";
    break; // Yellow
  case 11:
    ansiCode = "\033[1;36m";
    break; // Cyan
  case 13:
    ansiCode = "\033[1;35m";
    break; // Magenta
  case 9:
    ansiCode = "\033[1;34m";
    break; // Blue
  default:
    ansiCode = "\033[0m";
    break;
  }
  printf("%s", ansiCode);
#endif
}