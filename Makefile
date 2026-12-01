FPC ?= fpc

BUILD_DIR := build
LIB_DIR := lib

SOURCES := $(shell find . -mindepth 3 -maxdepth 3 -type f -name 'p[12].pas' -print 2>/dev/null | sed 's#^\./##')
PROGRAMS := $(SOURCES:.pas=)
BINARIES := $(PROGRAMS:%=$(BUILD_DIR)/%)
LIB_SOURCES := $(wildcard $(LIB_DIR)/*.pas)

FPCFLAGS := -Mobjfpc -Fu$(LIB_DIR) -gl

.DEFAULT_GOAL := all

.PHONY: all clean list $(PROGRAMS)

all: $(BINARIES)

$(BUILD_DIR)/%: %.pas $(LIB_SOURCES)
	@mkdir -p $(@D)
	$(FPC) $(FPCFLAGS) -FE$(@D) -FU$(@D) -o$@ $<

$(PROGRAMS): %: $(BUILD_DIR)/%

list:
	@printf '%s\n' $(PROGRAMS)

clean:
	rm -rf $(BUILD_DIR)
