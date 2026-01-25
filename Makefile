# Compiler and Flags
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17 -Iinclude

# Directories
SRC_DIR = source
OBJ_DIR = build
BIN_NAME = swiss_management

# Detect OS
ifeq ($(OS),Windows_NT)
    EXECUTABLE = $(BIN_NAME).exe
    RM = del /Q /F
    MKDIR = if not exist $(OBJ_DIR) mkdir $(OBJ_DIR)
    FIX_PATH = $(subst /,\,$1)
else
    EXECUTABLE = $(BIN_NAME)
    RM = rm -rf
    MKDIR = mkdir -p $(OBJ_DIR)
    FIX_PATH = $1
endif

# Source and Object Files
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)
OBJECTS = $(patsubst $(SRC_DIR)/%.cpp, $(OBJ_DIR)/%.o, $(SOURCES))

# Default target
all: $(OBJ_DIR) $(EXECUTABLE)

# Create build directory
$(OBJ_DIR):
	@$(MKDIR)

# Link
$(EXECUTABLE): $(OBJECTS)
	$(CXX) $(CXXFLAGS) $^ -o $@

# Compile
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Clean
clean:
	$(RM) $(call FIX_PATH,$(OBJ_DIR))
	$(RM) $(EXECUTABLE)

# Run
run: all
	./$(EXECUTABLE)

.PHONY: all clean run
