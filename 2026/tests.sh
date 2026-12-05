#!/bin/bash


echo "01"
cd 01-dusty-shed/
./dusty_shed.apl | diff - both_apl.sol
cd ..
