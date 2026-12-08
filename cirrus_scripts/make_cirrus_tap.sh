
if [ $1 == "genarr" ]; then
        numgen=3
        numtim=0
elif [ $1 == "snap" ]; then 
        numgen=2
        numtim=0
elif [ $1 == "gentim" ]; then
        numgen=0
        numtim=3
fi


code_dir=code
strgen="      parameter ( maxCtrlArr2D = $numgen )"
strtim="      parameter ( maxCtrlTim2D = $numtim )"

build_dir=build_$1_tap


cd ../$code_dir
sed "s/.*parameter ( maxCtrlArr2D.*/$strgen/" CTRL_SIZE.h > data.streamice.temp
mv data.streamice.temp CTRL_SIZE.h
sed "s/.*parameter ( maxCtrlTim2D.*/$strtim/" CTRL_SIZE.h > data.streamice.temp
mv data.streamice.temp CTRL_SIZE.h
cd $OLDPWD


if [ -d "../$build_dir" ]; then
  cd ../$build_dir
  rm -rf *
else
  echo 'Creating build directory'
  mkdir ../$build_dir
  cd ../$build_dir
fi

module load PrgEnv-gnu
make CLEAN

# in this line, you will need to point the -of flag to your optfile containing compilation options
$MITGCM_ROOTDIR/tools/genmake2 -mods=../$code_dir -tap -tap_extra='-defaultnocheckpoint -nooptim adjointliveness' -mpi -of=$HOME/own_scripts/dev_linux_amd64_gnu_archer2_petsc
make depend
make -j tap_adj
# i add this as most of my scripts expect the executable mitgcmuv_ad
cp mitgcmuv_tap_adj mitgcmuv_ad

