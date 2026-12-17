# QuadWild-BiMDF, as built for the ReQuad add-on

ReQuad (a Blender add-on) ships two programs built from QuadWild-BiMDF: `quadwild` and `quad_from_patches`.
They are licensed under GPL-3.0 (see upstream/LICENSE) and run as separate programs.

- `upstream/`: source of https://github.com/cgg-bern/quadwild-bimdf at commit cbda68e, with all submodules.
- `requad/`: the build scripts and patches used for the shipped binaries (macOS, Linux, Windows). The lemon patch is already applied in `upstream/libs/lemon`.

Build options: Release, `-DSATSUMA_ENABLE_BLOSSOM5=0` (no Blossom V), no Gurobi.
