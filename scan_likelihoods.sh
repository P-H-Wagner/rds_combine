#!/bin/bash

export datetime=$1
export fittype=$2
export rDsInit=$3
export rDsStarInit=$4
export paras=$5
export combYields=$6
export combSys=$7
export hbYields=$8
export dsMuYields=$9
export dsStarMuYields=${10}

echo "parsing paras as"
echo $paras
echo "parsing paras as"
echo $combYields
echo "parsing paras as"
echo $combSys
echo "parsing paras as"
echo $hbYields
echo "parsing paras as"
echo $dsMuYields
echo "parsing paras as"
echo $dsStarMuYields



########################
# Activate singularity #
########################
/cvmfs/cms.cern.ch/common/cmssw-el7 --bind /pnfs:/pnfs --bind /work:/work --command-to-run "./run_scan_likelihoods.sh ${datetime} ${fittype} ${rDsInit} ${rDsStarInit} ${paras} ${combYields} ${combSys} ${hbYields} ${dsMuYields} ${dsStarMuYields}"
#/cvmfs/cms.cern.ch/common/cmssw-el7 --bind /pnfs:/pnfs --bind /work:/work --command-to-run "./run_scan_likelihoods.sh ${datetime} ${fittype} ${rDsInit} ${rDsStarInit} ${paras} ${combYields} ${combSys} ${hbYields} ${dsMuYields} ${dsStarMuYields}" 
#/cvmfs/cms.cern.ch/common/cmssw-el7 --bind /pnfs:/pnfs --bind /work:/work --command-to-run "./run_scan_likelihoods.sh '${datetime}' '${fittype}' '${rDsInit}' '${rDsStarInit}' '${paras}' '${combYields}' '${combSys}' '${hbYields}' '${dsMuYields}' '${dsStarMuYields}'" 
