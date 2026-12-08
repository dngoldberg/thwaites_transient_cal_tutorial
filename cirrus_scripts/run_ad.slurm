#!/bin/sh
#SBATCH --time=8:00:00
#SBATCH --exclusive
#SBATCH --nodes=1
#SBATCH --tasks-per-node=100
#SBATCH --cpus-per-task=1
#SBATCH --partition=standard
#SBATCH --qos=standard
##SBATCH --reservation=shortqos

module load PrgEnv-gnu

# important: replace the path below with the equivalent path for your petsc installtion. The system need to know where to find
# libpetsc.so.X and it must be on the /epccfs share
export LD_LIBRARY_PATH=/epccfs/n02/n02/dngoldbe/petsc/petsc-3.14.2/arch-linux-c-opt/lib:$CRAY_LD_LIBRARY_PATH:$LD_LIBRARY_PATH
cd $SLURM_SUBMIT_DIR/../$1

bash opt_script.sh

exit
