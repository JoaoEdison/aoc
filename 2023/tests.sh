#!/bin/bash


echo "Tests will last more than one hour"

echo "01"
cd 01-trebuchet/
./trebuchet1.apl | diff - 01_apl.sol
cd ..

echo "02"
cd 02-cube-conundrum/
./cube_conundrum1.apl | diff - 01_apl.sol
./cube_conundrum2.apl | diff - 02_apl.sol
cd ..

echo "03"
cd 03-gear-ratios/
./gear_ratios1.apl | diff - 01_apl.sol
echo "Wait 2 minutes"
./gear_ratios2.apl | diff - 02_apl.sol
cd ..

echo "04"
cd 04-scratchcards/
./scratchcards1.apl | diff - 01_apl.sol
echo "Wait 1 minute"
./scratchcards2.apl | diff - 02_apl.sol
cd ..

echo "06"
cd 06-wait-for-it/
./wait_for_it1.apl < input | diff - 01_apl.sol
./wait_for_it2.apl < input | diff - 02_apl.sol
cd ..

echo "09"
cd 09-mirage-maintenance/
./mirage_maintenance1.apl | diff - 01_apl.sol
./mirage_maintenance2.apl | diff - 02_apl.sol
cd ..

echo "11"
cd 11-cosmic-expansion/
./cosmic_expansion1.apl | diff - 01_apl.sol
./cosmic_expansion2.apl | diff - 02_apl.sol
cd ..

echo "13"
cd 13-point-of-incidence/
./point_of_incidence1.apl | diff - 01_apl.sol
./point_of_incidence2.apl | diff - 02_apl.sol
cd ..

echo "14"
cd 14-parabolic-reflector-dish/
./parabolic_reflector1.apl | diff - 01_apl.sol
echo "Wait 25 minutes"
./parabolic_reflector2.apl | diff - 02_apl.sol
cd ..

echo "15"
cd 15-lens-library/
./lens_library1.apl < input | diff - 01_apl.sol
cd ..

echo "End"
