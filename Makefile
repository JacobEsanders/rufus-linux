# Linux Makefile for Rufus Port
# Copyright © 2025 Linux Port Contributors

# Compiler settings
CC = gcc
CFLAGS = -Wall -Wextra -std=gnu11 -g -O2
LDFLAGS = 
INCLUDES = -Iinclude -I../src -I../src/ext2fs -I../src/libcdio -I../src/bled

# Required Linux libraries
LINUX_LIBS = -lrt -lpthread -lm
GTK_CFLAGS = `pkg-config --cflags gtk+-3.0`
GTK_LIBS = `pkg-config --libs gtk+-3.0`

# Source directories
SRCDIR = src
INCDIR = include
RUFUS_SRCDIR = ../src

# Linux compatibility sources
LINUX_SOURCES = $(SRCDIR)/linux_compat.c \
                $(SRCDIR)/main.c

# Essential Rufus sources that can be adapted (exclude Windows-specific UI)
# Note: These will need adaptation to work with Linux compatibility layer
# RUFUS_SOURCES = $(RUFUS_SRCDIR)/badblocks.c \
#                $(RUFUS_SRCDIR)/format_ext.c \
#                $(RUFUS_SRCDIR)/hash.c \
#                $(RUFUS_SRCDIR)/iso.c \
#                $(RUFUS_SRCDIR)/parser.c \
#                $(RUFUS_SRCDIR)/stdfn.c
RUFUS_SOURCES =

# Object files
LINUX_OBJECTS = $(LINUX_SOURCES:.c=.o)
RUFUS_OBJECTS = $(RUFUS_SOURCES:.c=.o)
OBJECTS = $(LINUX_OBJECTS) $(RUFUS_OBJECTS)

# Target executables
CLI_TARGET = rufus-linux
GUI_TARGET = rufus-linux-gui

# Build rules
all: directories $(CLI_TARGET) $(GUI_TARGET)

directories:
	@mkdir -p $(SRCDIR)

$(CLI_TARGET): $(OBJECTS)
	$(CC) $(LDFLAGS) -o $@ $^ $(LINUX_LIBS)

$(GUI_TARGET): $(SRCDIR)/rufus_gui.o $(SRCDIR)/linux_compat.o
	$(CC) $(LDFLAGS) -o $@ $^ $(LINUX_LIBS) $(GTK_LIBS)

%.o: %.c
	$(CC) $(CFLAGS) $(INCLUDES) -D__LINUX__ -DRUFUS_LINUX_PORT -c $< -o $@

$(SRCDIR)/rufus_gui.o: $(SRCDIR)/rufus_gui.c
	$(CC) $(CFLAGS) $(GTK_CFLAGS) $(INCLUDES) -D__LINUX__ -DRUFUS_LINUX_PORT -c $< -o $@


# Build only CLI version
cli: directories $(CLI_TARGET)

# Build only GUI version  
gui: directories $(GUI_TARGET)

# Test the Linux compatibility layer
test: directories $(CLI_TARGET)
	@echo "Testing Linux compatibility layer..."
	@./$(CLI_TARGET) --test

# Clean up
clean:
	rm -f $(OBJECTS) $(SRCDIR)/rufus_gui.o $(CLI_TARGET) $(GUI_TARGET)

# Install dependencies (Ubuntu/Debian)
deps-ubuntu:
	@echo "Installing dependencies for Ubuntu/Debian..."
	sudo apt-get update
	sudo apt-get install -y \
		build-essential \
		pkg-config \
		libgtk-3-dev \
		libudev-dev \
		libblkid-dev \
		dosfstools \
		ntfs-3g \
		e2fsprogs

# Install dependencies (Red Hat/Fedora)
deps-fedora:
	@echo "Installing dependencies for Red Hat/Fedora..."
	sudo dnf install -y \
		gcc \
		systemd-devel \
		libblkid-devel \
		dosfstools \
		ntfs-3g \
		e2fsprogs

# Install dependencies (Arch)
deps-arch:
	@echo "Installing dependencies for Arch Linux..."
	sudo pacman -S --needed \
		gcc \
		systemd \
		util-linux \
		dosfstools \
		ntfs-3g \
		e2fsprogs

.PHONY: all cli gui clean test deps-ubuntu deps-fedora deps-arch directories
