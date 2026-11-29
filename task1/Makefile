compiler = c++

BUILD = build
EXEC = $(BUILD)/solver
LIB = $(BUILD)/liblinear.a

SRC = Matrix.cpp Vector.cpp
OBJ = $(SRC:%.cpp=$(BUILD)/%.o)

all: $(EXEC)
	./$(EXEC)

lib: $(LIB)

$(EXEC): $(BUILD)/main.o $(LIB)
	$(compiler) -o $@ $^

$(LIB): $(OBJ)
	ar rcs $@ $^

$(BUILD)/%.o: %.cpp | $(BUILD)
	$(compiler) -c $< -o $@

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/main.o $(BUILD)/Matrix.o: Matrix.h Vector.h
$(BUILD)/Vector.o: Vector.h

clean:
	rm -rf $(BUILD)