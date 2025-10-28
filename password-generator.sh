#!/bin/bash

echo "========================================="
echo "    PASSWORD COMPLEXITY GENERATOR"
echo "========================================="
echo ""

echo " WEAK (8 chars, basic):"
echo "------------------------"
for i in {1..3}; do
    tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 8
    echo ""
done
echo ""

echo " MEDIUM (12 chars, with symbols):"
echo "-------------------------------"
for i in {1..3}; do
    tr -dc 'A-Za-z0-9!@#$%^&*' < /dev/urandom | head -c 12
    echo ""
done
echo ""

echo " STRONG (16 chars, full complexity):"
echo "----------------------------------"
for i in {1..3}; do
    tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 16
    echo ""
done
echo ""

echo " MAXIMUM (24 chars, ultra secure):"
echo "--------------------------------"
for i in {1..2}; do
    tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 24
    echo ""
done
