CC=gcc
CFLAGS=-Os -Wall
LIBS=-lz -lpng -lhidapi-hidraw -lusb

ifeq ($(shell uname -s),Darwin)
BREW_PREFIX:=$(shell brew --prefix 2>/dev/null || echo /opt/homebrew)
CFLAGS+=-I$(BREW_PREFIX)/include
LIBS=-lz -lpng -lhidapi -lusb -L$(BREW_PREFIX)/lib
endif
OBJS=readpng.o  main.o badge.o gfx/font.o gfx/lucida_font.o gfx/courier_font.o

all: badge

badge: $(OBJS)
	gcc   $(OBJS) $(LIBS) -o badge



.c.o:
	$(CC) -c $(CFLAGS) -o $@ $<



clean:
	rm *.o gfx/*.o badge
