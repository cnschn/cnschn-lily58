#!/bin/bash

BOARD=nice_nano_v2

PRISTINE=0

# check for flags
for arg in "$@"; do
  if [[ "$arg" == "-p" ]]; then
    PRISTINE=1
    shift
  fi
done

# after flags, one positional argument has to remain
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <shield>" >&2
    exit 2
fi

SHIELD=$1

# We always pass the build dir
ARGS="-d build/$SHIELD"

if [[ $PRISTINE -eq 1 ]]; then
  ARGS+=" -p"
fi

# If we have a previous build, we just pass the build dir, otherwise we need all other arguments.
# Also for pristine builds everything is needed.
if [[ ! -f "build/$SHIELD/zephyr/zmk.uf2" ]] || [[ $PRISTINE -eq 1 ]]; then
  ARGS+=" -s zmk/app -b $BOARD -- -DZMK_CONFIG=$(pwd)/config -DZEPHYR_TOOLCHAIN_VARIANT=zephyr -DSHIELD=$SHIELD"
fi

west build $ARGS
