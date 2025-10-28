#!/bin/bash

echo "=================================================="
echo "       STRONG PASSWORD GENERATOR"
echo "  (Following Best Practices)"
echo "=================================================="
echo ""

# Function to generate strong passwords following best practices
generate_strong_password() {
    local length=$1
    local type=$2
    
    echo "Generating $type password ($length characters)..."
    echo "------------------------------------------------"
    
    # Calculate optimal character distribution
    local upper=$((length * 25 / 100))  # 25% uppercase
    local lower=$((length * 25 / 100))  # 25% lowercase  
    local digits=$((length * 25 / 100)) # 25% numbers
    local symbols=$((length * 25 / 100)) # 25% symbols
    
    # Ensure minimum counts
    if [ $upper -lt 2 ]; then upper=2; fi
    if [ $lower -lt 2 ]; then lower=2; fi
    if [ $digits -lt 2 ]; then digits=2; fi
    if [ $symbols -lt 2 ]; then symbols=2; fi
    
    # Adjust for any rounding issues
    local total=$((upper + lower + digits + symbols))
    local adjustment=$((length - total))
    if [ $adjustment -gt 0 ]; then
        upper=$((upper + adjustment))
    fi
    
    # Generate required characters
    local upper_chars=$(tr -dc 'A-Z' < /dev/urandom | head -c $upper)
    local lower_chars=$(tr -dc 'a-z' < /dev/urandom | head -c $lower)
    local digit_chars=$(tr -dc '0-9' < /dev/urandom | head -c $digits)
    local symbol_chars=$(tr -dc '!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c $symbols)
    
    # Combine and shuffle
    local combined="$upper_chars$lower_chars$digit_chars$symbol_chars"
    local password=$(echo "$combined" | fold -w1 | shuf | tr -d '\n')
    
    echo "Password: $password"
    echo "Length: ${#password} characters"
    
    # Show character breakdown
    local actual_upper=$(echo "$password" | tr -cd 'A-Z' | wc -c)
    local actual_lower=$(echo "$password" | tr -cd 'a-z' | wc -c)
    local actual_digits=$(echo "$password" | tr -cd '0-9' | wc -c)
    local actual_symbols=$(echo "$password" | tr -cd '!@#$%^&*()_+-=[]{}|;:,.<>?/' | wc -c)
    
    echo "Character Breakdown:"
    echo "  Uppercase: $actual_upper, Lowercase: $actual_lower, Digits: $actual_digits, Symbols: $actual_symbols"
    echo ""
}

# Function to check password against best practices
check_best_practices() {
    local password="$1"
    local length=${#password}
    
    echo "BEST PRACTICES CHECK:"
    echo "---------------------"
    
    # Check length
    if [ $length -ge 16 ]; then
        echo "PASS - Length: EXCELLENT (16+ characters)"
    elif [ $length -ge 12 ]; then
        echo "PASS - Length: GOOD (12-15 characters)" 
    else
        echo "FAIL - Length: TOO SHORT (should be 12+ characters)"
    fi
    
    # Check character diversity
    local upper=$(echo "$password" | tr -cd 'A-Z' | wc -c)
    local lower=$(echo "$password" | tr -cd 'a-z' | wc -c)
    local digits=$(echo "$password" | tr -cd '0-9' | wc -c)
    local symbols=$(echo "$password" | tr -cd '!@#$%^&*()_+-=[]{}|;:,.<>?/' | wc -c)
    
    if [ $upper -ge 2 ]; then
        echo "PASS - Uppercase: GOOD ($upper characters)"
    else
        echo "FAIL - Uppercase: NEEDS MORE (should have 2+)"
    fi
    
    if [ $lower -ge 2 ]; then
        echo "PASS - Lowercase: GOOD ($lower characters)"
    else
        echo "FAIL - Lowercase: NEEDS MORE (should have 2+)"
    fi
    
    if [ $digits -ge 2 ]; then
        echo "PASS - Digits: GOOD ($digits characters)"
    else
        echo "FAIL - Digits: NEEDS MORE (should have 2+)"
    fi
    
    if [ $symbols -ge 2 ]; then
        echo "PASS - Symbols: GOOD ($symbols characters)"
    else
        echo "FAIL - Symbols: NEEDS MORE (should have 2+)"
    fi
    
    # Check for common patterns
    if [[ "$password" =~ (123|234|345|456|567|678|789|012) ]]; then
        echo "FAIL - Contains sequential numbers"
    fi
    
    if [[ "$password" =~ (abc|bcd|cde|def|efg|fgh|ghi|hij|ijk|jkl|klm|lmn|mno|nop|opq|pqr|qrs|rst|stu|tuv|uvw|vwx|wxy|xyz) ]]; then
        echo "FAIL - Contains sequential letters"
    fi
    
    if [[ "$password" =~ (.)\1{2,} ]]; then
        echo "FAIL - Contains repeated characters"
    fi
    
    echo ""
}

# Generate different strength levels
echo "1. STANDARD STRENGTH (16 characters)"
echo "===================================="
generate_strong_password 16 "Standard"
check_best_practices "$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 16)"

echo "2. HIGH STRENGTH (20 characters)"
echo "================================"
generate_strong_password 20 "High"
check_best_practices "$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 20)"

echo "3. MAXIMUM STRENGTH (24 characters)"
echo "==================================="
generate_strong_password 24 "Maximum"
check_best_practices "$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 24)"

echo "4. QUICK BATCH GENERATION"
echo "========================="
echo "Generating 3 strong passwords (16 chars each):"
for i in {1..3}; do
    echo "Password $i: $(tr -dc 'A-Za-z0-9!@#$%^&*' < /dev/urandom | head -c 16)"
done

echo ""
echo "BEST PRACTICES SUMMARY:"
echo "======================="
echo "1. LENGTH: Use 12+ characters (16+ for important accounts)"
echo "2. DIVERSITY: Include all character types:"
echo "   - Uppercase letters (A-Z)"
echo "   - Lowercase letters (a-z)"
echo "   - Numbers (0-9)"
echo "   - Symbols (!@#$%^&* etc.)"
echo "3. RANDOMNESS: Avoid patterns, sequences, dictionary words"
echo "4. UNIQUENESS: Use different passwords for each account"
echo "5. STORAGE: Use a password manager"
echo ""
echo "Use 'password-scoring-tool.sh' to test any password!"
