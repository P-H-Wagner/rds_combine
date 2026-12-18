#!/bin/bash

export datetime=$1

rDsInit="0.297"
rDsStarInit="0.245"

########################
# Activate singularity #
########################

cd /work/pahwagne/releases/CMSSW_11_3_4/src/HiggsAnalysis/CombinedLimit/rds_combine
/cvmfs/cms.cern.ch/common/cmssw-el7 --bind /pnfs:/pnfs --bind /work:/work --command-to-run "./run_plotImpacts.sh ${datetime} ${rDsInit} ${rDsStarInit} " 
 
