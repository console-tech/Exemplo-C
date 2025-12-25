CC := gcc
AR := ar

CFLAGS := -O3 -Wall
ARFLAGS := rcs

APPS := apps
SRC := src
INC := include
OBJ := obj
BIN := bin
LIB := lib

PROJECT_NAME := ShapeApp
LIB_NAME := shape

OBJS := \
	$(OBJ)/shape.o \
	$(OBJ)/sum.o

STATIC_LIB := $(LIB)/lib$(LIB_NAME).a
TARGET := $(BIN)/$(PROJECT_NAME)

all: clean $(TARGET)

# ==========================
# App final
# ==========================
$(TARGET): $(STATIC_LIB) $(APPS)/*.c | $(BIN)
	$(CC) $(CFLAGS) $(APPS)/*.c \
		-I $(INC) \
		-L $(LIB) -l$(LIB_NAME) \
		-o $@

# ==========================
# Biblioteca estática
# ==========================
$(STATIC_LIB): $(OBJS) | $(LIB)
	$(AR) $(ARFLAGS) $@ $^

# ==========================
# Objetos
# ==========================
$(OBJ)/%.o: $(SRC)/%.c $(INC)/%.h | $(OBJ)
	$(CC) $(CFLAGS) -c $< -I $(INC) -o $@

# ==========================
# Diretórios
# ==========================
$(OBJ):
	mkdir -p $(OBJ)

$(BIN):
	mkdir -p $(BIN)

$(LIB):
	mkdir -p $(LIB)

# ==========================
# Utilitários
# ==========================
run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(OBJ) $(BIN) $(LIB)