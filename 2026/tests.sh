#!/bin/bash


echo "01"
cd 01-dusty-shed/
./dusty_shed.apl | diff - both_apl.sol
./dusty_shed.bqn | diff - both_bqn.sol
cd ..
