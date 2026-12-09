# NEW FOLDER IN ORDER TO RUN EXPERIMENT ON CIRRUS

STEPS:
- Clone on Cirrus
- Upload contents of `input/` directory so you do not need to create binaries on Cirrus
- Clone `m1qn3_optim` into top level directory of Repo

BUILD EXPERIMENT:
- adjust SIZE.h to have 10x10 cores. (or more if you can manage)
- Very similar to on Bow. Make sure path to optfile is correct and you have your PETSC_DIR path set in .bashrc

RUN EXPERIMENT:
- make sure number of cores in `run_ad.slurm` is correct
- adapt path to petsc library in `run_ad.slurm` as needed
- make sure your $HECACC environment variable is set to `n02-BISTO` (happens when you source the `mit_archer.sh` file) -- or just replace in `submit_ad.sh` with the actual text
- Run with `bash submit_ad.sh` with single command line argument `tap`.
