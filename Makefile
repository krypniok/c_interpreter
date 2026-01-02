CC = gcc
CFLAGS = -std=c11 -ffast-math -O3
LIBS = -lm

SRCDIR = .
BINDIR = .

SRCS = $(wildcard $(SRCDIR)/*.c)
OBJS = $(SRCS:$(SRCDIR)/%.c=$(BINDIR)/%.o)

TARGET = interpreter

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(BINDIR)/$@ $(LIBS)

$(BINDIR)/%.o: $(SRCDIR)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(BINDIR)/$(TARGET)
