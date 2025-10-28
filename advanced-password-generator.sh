#!/bin/bash

echo "===================================================================="
echo "               ADVANCED PASSWORD GENERATOR"
echo "  (Uppercase, Lowercase, Numbers, Symbols, Length Variations)"
echo "===================================================================="
echo ""

# Function to ensure at least one of each required character type
generate_balanced_password() {
    local length=$1
    local min_upper=$2
    local min_lower=$3
    local min_digits=$4
    local min_symbols=$5
    
    # Generate required characters
    local upper=$(tr -dc 'A-Z' < /dev/urandom | head -c $min_upper)
    local lower=$(tr -dc 'a-z' < /dev/urandom | head -c $min_lower)
    local digits=$(tr -dc '0-9' < /dev/urandom | head -c $min_digits)
    local symbols=$(tr -dc '!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c $min_symbols)
    
    # Calculate remaining characters needed
    local total_required=$((min_upper + min_lower + min_digits + min_symbols))
    local remaining=$((length - total_required))
    
    # Generate remaining characters from all types
    local all_chars=""
    if [ $remaining -gt 0 ]; then
        all_chars=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c $remaining)
    fi
    
    # Combine and shuffle
    local combined="$upper$lower$digits$symbols$all_chars"
    echo "$combined" | fold -w1 | shuf | tr -d '\n'
}

echo "1. BASIC VARIATIONS (8-10 characters):"
echo "======================================"

echo "a) All types balanced (8 chars):"
generate_balanced_password 8 2 3 2 1
echo ""

echo "b) Symbol focused (10 chars):"
generate_balanced_password 10 2 3 2 3
echo ""

echo "c) Number heavy (9 chars):"
generate_balanced_password 9 1 3 4 1
echo ""

echo ""

echo "2. MEDIUM STRENGTH (12-14 characters):"
echo "======================================"

echo "a) Well balanced (12 chars):"
generate_balanced_password 12 3 4 3 2
echo ""

echo "b) Upper case emphasis (13 chars):"
generate_balanced_password 13 5 4 2 2
echo ""

echo "c) Symbol rich (14 chars):"
generate_balanced_password 14 2 4 3 5
echo ""

echo ""

echo "3. HIGH STRENGTH (16-18 characters):"
echo "===================================="

echo "a) Maximum diversity (16 chars):"
generate_balanced_password 16 4 5 4 3
echo ""

echo "b) Extended length (18 chars):"
generate_balanced_password 18 5 6 4 3
echo ""

echo "c) Security optimized (17 chars):"
generate_balanced_password 17 4 5 3 5
echo ""

echo ""

echo "4. ENTERPRISE LEVEL (20+ characters):"
echo "===================================="

echo "a) Ultra secure (20 chars):"
generate_balanced_password 20 5 7 4 4
echo ""

echo "b) Maximum length (24 chars):"
generate_balanced_password 24 6 8 5 5
echo ""

echo "c) Extreme security (28 chars):"
generate_balanced_password 28 7 10 6 5
echo ""

echo ""

echo "5. SPECIALIZED PATTERNS:"
echo "========================"

echo "a) Readable pattern (3 groups):"
for i in {1..3}; do
    tr -dc 'A-Z' < /dev/urandom | head -c 2
    tr -dc 'a-z' < /dev/urandom | head -c 3
    tr -dc '0-9' < /dev/urandom | head -c 1
    tr -dc '!@#$' < /dev/urandom | head -c 1
    if [ $i -lt 3 ]; then echo -n "-"; fi
done
echo "" && echo ""

echo "b) Mixed segments (4 segments):"
for i in {1..4}; do
    case $i in
        1) tr -dc 'A-Z' < /dev/urandom | head -c 3 ;;
        2) tr -dc 'a-z' < /dev/urandom | head -c 4 ;;
        3) tr -dc '0-9' < /dev/urandom | head -c 3 ;;
        4) tr -dc '!@#$%^&*' < /dev/urandom | head -c 2 ;;
    esac
done
echo "" && echo ""

echo "c) Alternating types:"
for i in {1..6}; do
    case $((i % 4)) in
        0) tr -dc 'A-Z' < /dev/urandom | head -c 1 ;;
        1) tr -dc 'a-z' < /dev/urandom | head -c 1 ;;
        2) tr -dc '0-9' < /dev/urandom | head -c 1 ;;
        3) tr -dc '!@#' < /dev/urandom | head -c 1 ;;
    esac
done
echo "" && echo ""

echo "6. QUICK BATCH GENERATION:"
echo "=========================="
echo "Generating 5 random passwords with different compositions..."
echo ""

for i in {1..5}; do
    length=$((12 + RANDOM % 12))
    upper=$((2 + RANDOM % 4))
    lower=$((3 + RANDOM % 5))
    digits=$((2 + RANDOM % 3))
    symbols=$((1 + RANDOM % 4))
    
    echo "Password $i: $(generate_balanced_password $length $upper $lower $digits $symbols)"
done
