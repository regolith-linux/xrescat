VERSION ?= 1.2

CPPFLAGS := -DVERSION=\"$(VERSION)\" $(CPPFLAGS)
CFLAGS ?= -O2 -Wall -Werror
LDFLAGS := -lX11 $(LDFLAGS)

# PREFIX is where xrescat runs from, DESTDIR the staging root it is
# installed into: make PREFIX=/usr DESTDIR=/tmp/pkg install
PREFIX ?= /usr
BINDIR ?= $(PREFIX)/bin
MANDIR ?= $(PREFIX)/share/man/man1

all: xrescat

xrescat: xrescat.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $? -o $@ $(LDFLAGS)

install: xrescat
	install -Dm 755 $< $(DESTDIR)$(BINDIR)/xrescat
	install -Dm 644 xrescat.1 $(DESTDIR)$(MANDIR)/xrescat.1

clean:
	rm -f xrescat

.PHONY: all install clean
