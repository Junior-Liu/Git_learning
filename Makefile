########### Makefile ############
# ========== Define path and target ==========
BUILD_DIR = ./build
OBJ_DIR = ./build/obj
SRC_DIR = ./src

PROGRAMS = \
	$(BUILD_DIR)/testMake

OBJECTS = \
	$(OBJ_DIR)/testMake.o

CC = g++
CPPFLAGS = -std=c++17

# Check and create build/obj directories (if not exist)
#$(shell mkdir -p $(dir $@)

# ========== Compile ==========
# Grand Goal: create all executable files
all: $(PROGRAMS)

# >>>Linking<<< rules: link .o files to create executables
# Format: $(BUILD_DIR)/program: $(OBJ_DIR)/program.o
# $@: target file (e.g. build/TestMake); $^: all dependency (e.g. build/obj/TestMake.o)
$(PROGRAMS): $(BUILD_DIR)/%: $(OBJ_DIR)/%.o
	$(CC) $(CPPFLAGS) -o $@ $^
	echo ">>> Linked "$(OBJ_DIR)/$*.o" to "$@".

# >>>Compilation<<< rules: compile .cpp to .o files
# Format: $(OBJ_DIR)/program.o: src/source.cpp (e.g. src/program.cpp, src/program.h)
$(OBJ_DIR)/%.o: src/%.cpp #%.h
	$(CC) $(CPPFLAGS) -c $(SRC_DIR)/$*.cpp -o $@
	echo ">>> Compiled "$(SRC_DIR)/$*.cpp" to "$@".

# >>>Run<<< rules: run executables
# Format: run: $(BUILD_DIR)/program
run: $(BUILD_DIR)/$(PROGRAMS)
	echo ">>> Running $^..."
	$(BUILD_DIR)/$(PROGRAMS)

# >>>Debug<<< rules: compile with debug flags
debug: $(BUILD_DIR)/$(PROGRAMS)
	echo ">>> Compiling with debug flags..."
#	@$(MAKE) clean
#	@$(MAKE) CPPFLAGS+=' -g'
	gdb $(BUILD_DIR)/$(PROGRAMS)
#CPPFLAGS += -g

#%: %.cpp
#	$(CC) $(CPPFLAGS) $*.cpp -o $*

# ========== Assistant commands ==========
# Echo
echo:
	@echo "testMake"

# Test
test:
	@echo "Running tests..."
	./$(BUILD_DIR)/$(PROGRAMS)

# Clean up build files
# clean build/ and build/obj directories
clean:
	rm -rf $(BUILD_DIR) $(OBJ_DIR)
	echo ">>> Cleaned up build files."