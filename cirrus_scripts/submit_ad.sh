#!/bin/bash
################################################
# Start a self-resubmitting simulation.
################################################

# ID number for run
JOBNO=00

# clean run directory and link all required files

# record start times
TIMEQSTART="$(date +%s)"
echo Start-time `date` >> ../run_forward/times

if [[ $2 == R ]]; then
	echo "restarting..."
else
	echo "No restart"
	bash prepare_tc.sh $1
fi


echo $TIMEQSTART
# submit the job chain
run_folder=run_tc_$1
echo $run_folder
sbatch --job-name=thwaites$1 -A $HECACC run_ad.slurm $run_folder
