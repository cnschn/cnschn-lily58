.DEFAULT_GOAL := build
.PHONY: init build

# The shields we need to compile for
ALL_SHIELDS := lily58_left lily58_right


# Our build output directory is `build/<shield>/`, so
# `build/<shield>/zephyr/zmk.uf2` is the final deliverable. We
# generate it using a separate shell script which calls `west build`
# (with some additional logic). We also depend on the "init" phony
# target which makes sure the west workspace is set up.
build/%/zephyr/zmk.uf2: init
	./build.sh $*


# Our default build target just requests the final `zmk.uf2` file for
# all of our shields.
build: $(patsubst %,build/%/zephyr/zmk.uf2,$(ALL_SHIELDS))


# This being a phony target is useful even if it's just "proxying" the
# single dependency on `.west/config`, because it forces the build
# target above to always be executed - we want that so cmake/ninja can
# do the real evaluation if anything needs to be compiled
init: .west/config

.west/config:
	west init -l config
	west update
