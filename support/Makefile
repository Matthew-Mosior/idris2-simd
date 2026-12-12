IDRIS ?= idris2

TARGET = simd-idris
TARGET_VERSION ?= 0.1.0

INSTALLDIR = `$(IDRIS) --libdir`/simd-$(TARGET_VERSION)
LIBDIR = "$(INSTALLDIR)/lib"

CC ?= cc
CFLAGS ?= -O3 -Wall -Wextra -Wpedantic
CPPFLAGS ?=
LDFLAGS ?=
BACKEND ?= simde

override LDFLAGS += -fuse-ld=lld

UNAME := $(shell uname -s)

ifeq ($(UNAME),Darwin)
LLD_PREFIX ?= $(shell brew --prefix lld 2>/dev/null)

ifneq ($(strip $(LLD_PREFIX)),)
override LDFLAGS += --ld-path="$(LLD_PREFIX)/bin/ld64.lld"
endif
endif

ifeq ($(BACKEND),simde)
CPPFLAGS += -DSIMD_USE_SIMDE

ifeq ($(UNAME),Darwin)
SIMDE_PREFIX ?= $(shell brew --prefix simde 2>/dev/null)

ifneq ($(strip $(SIMDE_PREFIX)),)
CPPFLAGS += -I$(SIMDE_PREFIX)/include
endif
endif

else ifneq ($(BACKEND),scalar)
$(error BACKEND must be simde or scalar)
endif

ifeq ($(UNAME),Darwin)
EXT = dylib
SHARED = -dynamiclib
else
EXT = so
SHARED = -shared
endif

SRC := $(wildcard *.c)
HDR := $(wildcard *.h)
OUT := .native/$(BACKEND)
LIB := $(OUT)/$(TARGET).$(EXT)

.PHONY: all install clean test-c bench-c

all: $(LIB)
	cp $(LIB) $(TARGET).$(EXT)

$(OUT):
	mkdir -p $@

$(LIB): $(SRC) $(HDR) Makefile | $(OUT)
	$(CC) $(CPPFLAGS) $(CFLAGS) -std=c11 -fPIC \
		$(SHARED) $(SRC) $(LDFLAGS) -o $@

install: all
	mkdir -p $(LIBDIR)
	install $(TARGET).$(EXT) $(LIBDIR)

$(OUT)/test: ../test/test.c $(SRC) $(HDR) Makefile | $(OUT)
	$(CC) $(CPPFLAGS) $(CFLAGS) -std=c11 \
		-I. $< $(SRC) $(LDFLAGS) -o $@

test-c: $(OUT)/test
	$(OUT)/test

$(OUT)/bench: ../profile/bench.c $(SRC) $(HDR) Makefile | $(OUT)
	$(CC) $(CPPFLAGS) $(CFLAGS) -std=c11 \
		-I. $< $(SRC) $(LDFLAGS) -o $@

bench-c: $(OUT)/bench
	$(OUT)/bench

clean:
	rm -rf .native
	rm -f $(TARGET) $(TARGET).so $(TARGET).dylib
