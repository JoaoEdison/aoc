#!/bin/bash


echo "01"
cd 01-dusty-shed/
./dusty_shed.apl | diff - both_apl.sol
./dusty_shed.bqn | diff - both_bqn.sol
cd ..

echo "02"
cd 02-fulminating-farmland/
cat input | ./fulminating_farmland.apl | tail -n 3 | diff - both_apl.sol
./fulminating_farmland.bqn | diff - both_bqn.sol
cd ..

echo "08"
cd 08-word-pass/
./word_pass_part_1.apl | tail -n 2 | diff - 01_apl.sol
cd ..
