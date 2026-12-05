#!/bin/bash

echo "01"
cd 01-not-quite-lisp/
cat input | ./not_quite_lisp1.apl | diff - 01_apl.sol
cat input | ./not_quite_lisp2.apl | diff - 02_apl.sol
./not_quite_lisp.bqn | diff - both_bqn.sol
cd ..

echo "02"
cd 02-i-was-told-there-would-be-no-math/
./i_was_told1.apl | tail -n 2 | diff - 01_apl.sol
./i_was_told2.apl | tail -n 2 | diff - 02_apl.sol
./i_was_told.bqn | diff - both_bqn.sol
cd ..

echo "03"
cd 03-perfectly-spherical-houses-in-a-vacuum/
cat input | ./perfectly_spherical_houses1.apl | tail -n 2 | diff - 01_apl.sol
cat input | ./perfectly_spherical_houses2.apl | tail -n 2 | diff - 02_apl.sol
./perfectly_spherical_houses.bqn | diff - both_bqn.sol
cd ..
