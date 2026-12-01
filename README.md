# cnschn's lily58 ZMK config

Simple tooling for a local build.


## Prerequisites

This needs

- The Zephyr SDK to be installed
- `west` with `pyelftools` (I like `uv tool install --with pyelftools west`)


## Building

Just `make`. This will run `west init`/`west update` if necessary, and
then `west build` for each of the shields.