#!/bin/bash


echo "01"
cd 01-secret-entrance/
./secret_entrance.apl | diff - both_apl.sol
./secret_entrance.bqn | diff - both_bqn.sol
cd ..

cd 02-gift-shop/
echo "Wait 2 minutes"
cat input | ./gift_shop.apl | tail -n 3 | diff - both_apl.sol
echo "Fim"
echo "Wait 5 seconds"
./gift_shop.bqn | diff - both_bqn.sol
echo "Fim"
cd ..

echo "03"
cd 03-lobby/
./lobby.apl | diff - both_apl.sol
./lobby.bqn | diff - both_bqn.sol
cd ..

echo "04"
cd 04-printing-department/
./printing_department.apl | tail -n 3 | diff - both_apl.sol
./printing_department.bqn | diff - both_bqn.sol
cd ..

echo "05"
cd 05-cafeteria/
./cafeteria1.apl | tail -n 2 | diff - 01_apl.sol
./cafeteria1.bqn | diff - 01_bqn.sol
rm cafeteria2.out
cc cafeteria2.c -o cafeteria2.out 2> /dev/null
./cafeteria2.out < input | diff - 02_c.sol
cd ..

echo "06"
cd 06-trash-compactor/
./trash_compactor.apl | tail -n 3 | diff - both_apl.sol
./trash_compactor.bqn | diff - both_bqn.sol
cd ..

echo "07"
cd 07-laboratories/
./laboratories1.apl | tail -n 2 | diff - 01_apl.sol
./laboratories1.bqn | diff - 01_bqn.sol
rm laboratories.out
cc laboratories.c -o laboratories.out 2> /dev/null
./laboratories.out < input | diff - both_c.sol
cd ..

echo "08"
cd 08-playground/
echo "Wait 5 minutes"
./playground.apl | tail -n 3 | head -n 2 | diff - both.sol
./playground.bqn | diff - both.sol
cd ..
