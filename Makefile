CC := gcc
CFLAGS := -O3 -Wall

APPS := apps
SRC := src
INC := include
OBJ := obj
BIN := bin

PROJECT_NAME := ShapeApp

OBJS := \
	$(OBJ)/shape.o \
	$(OBJ)/sum.o

TARGET := $(BIN)/$(PROJECT_NAME)

all: clean $(TARGET)

$(TARGET): $(OBJS) $(APPS)/main.c | $(BIN)
	$(CC) $(CFLAGS) $(APPS)/main.c $(OBJS) -I $(INC) -o $@

$(OBJ)/%.o: $(SRC)/%.c $(INC)/%.h | $(OBJ)
	$(CC) $(CFLAGS) -c $< -I $(INC) -o $@

$(OBJ):
	mkdir -p $(OBJ)

$(BIN):
	mkdir -p $(BIN)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(OBJ) $(BIN)
