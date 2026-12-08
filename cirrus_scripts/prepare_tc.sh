#!/bin/bash

if [[ -z ${1:-} ]]; then
    echo "Missing argument: 'oad' or 'tap'"
    exit 1
elif [[ $1 == "tap" || $1 == "oad" ]]; then
    echo "Valid argument: $1"
else
    echo "Invalid argument: $1"
    exit 1
fi

run_folder=run_tc_$1
echo $run_folder
if [ -d "../$run_folder" ]; then
  cd ../$run_folder
  rm -rf *
else
  mkdir ../$run_folder
  cd ../$run_folder
fi

inputdir=input

ln -s ../$inputdir/*bin .
ln -s ../$inputdir/data* .
ln -s data.streamice_gentim data.streamice
ln -s data.ctrl_gentim data.ctrl
ln -s ../$inputdir/eedata .
ln -s $OLDPWD/clear_optim.sh .
ln -s $OLDPWD/opt_script.sh .
ln -s $OLDPWD/add0upto3c .

# this is a template of how to change runtime arguments using sed
# it is not done on a softlinked file so as not to change the original
# but rather the file is copied from the input directory.
#
# the command replaces any line containing the characters in between .* and .* by the following string
rm data
cp ../input/data ./
strtimestep=" nTimesteps=96,"
sed "s/.*nTimesteps=.*/$strtimestep/" data > temp
mv temp data

ln -s ../input/velocity_constraints .
ln -s ../input/surface_constraints .

builddir=build_gentim_$1
ln -s ../${builddir}/mitgcmuv_ad .

# at this point we need to build m1qn3. It is important that the makefile contains the same compiler options as 
# the MITgcm makefile, so we use a template specialised for cirrus.
module load PrgEnv-gnu

optimdir=OPTIM
optimbuilddir="../../optim_m1qn3/src"

if [ ! -d "$optimdir" ]; then
 mkdir -p $optimdir
fi

if [ ! -d "gradcontrol" ]; then
 mkdir -p gradcontrol
fi

cd $optimdir
rm optim.x
rm data.optim
rm data.ctrl
cd $optimbuilddir
cp ../../cirrus_scripts/Makefile ./
str="                  -I../../$builddir"
sed "s@.*-I../../build_ad.*@$str@" Makefile > makefile_temp;
mv makefile_temp Makefile
make clean; make depend; make;
cd $OLDPWD
cp $optimbuilddir/optim.x .
ln -s ../data.optim .
ln -s ../data.ctrl .
cd ..
# now prepare the folder for opt_script.csh to work
./clear_optim.sh



