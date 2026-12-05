#!/bin/bash

echo "01"
cd 01-no-time-for-a-taxicab/
cat input | ./no_time.apl | tail -n 3 | head -n 2 | diff - both.sol
./no_time.bqn | diff - both.sol
cd ..
