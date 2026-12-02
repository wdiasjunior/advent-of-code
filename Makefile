
UNAME_S = $(shell uname -s)

# CC = gcc
CC = clang

CFLAGS = -std=c23 -O2 -g -Wall -Wextra -Wpedantic -fPIC
CFLAGS += -fsanitize=address,undefined

SRC := $(shell find src -name '*.c' 2>/dev/null)
OBJ = $(SRC:.c=.o)
BIN = bin

TARGET = aoc

.PHONY: all run clean

all: $(OBJ)
	mkdir -p ./$(BIN)
	$(CC) $(CFLAGS) -o $(BIN)/$(TARGET) $(OBJ)

run: all
	@if [ -n "$(in)" ]; then \
		./$(BIN)/$(TARGET) < "$(in)"; \
	else \
		./$(BIN)/$(TARGET); \
	fi

clean:
	rm -rf $(BIN) $(OBJ)
