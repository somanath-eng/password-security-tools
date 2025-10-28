#!/bin/bash

echo "===================================================================="
echo "          PASSWORD GENERATOR WITH DETAILED SCORING & FEEDBACK"
echo "===================================================================="
echo ""

# Enhanced password strength checking with detailed scoring
check_password_with_feedback() {
    local password="$1"
    local description="$2"
    local score=0
    local max_score=20
    local length=${#password}
    local feedback=""
    
    echo "TESTING: $description"
    echo "Password: $password"
    echo "Length: $length characters"
    
    # Character type analysis
    local upper=$(echo "$password" | tr -cd 'A-Z' | wc -c)
    local lower=$(echo "$password" | tr -cd 'a-z' | wc -c)
    local digits=$(echo "$password" | tr -cd '0-9' | wc -c)
    local symbols=$(echo "$password" | tr -cd '!@#$%^&*()_+-=[]{}|;:,.<>?/' | wc -c)
    
    echo "Character Analysis:"
    echo "   Uppercase: $upper, Lowercase: $lower, Digits: $digits, Symbols: $symbols"
    echo ""
    
    # SCORING BREAKDOWN
    echo "SCORING BREAKDOWN:"
    echo "-------------------"
    
    # Length scoring (max: 5 points)
    local length_score=0
    if [ $length -ge 8 ]; then length_score=1; feedback+="✓ Minimum length (8)+1 point\n"; fi
    if [ $length -ge 12 ]; then length_score=3; feedback+="✓ Good length (12)+3 points\n"; fi
    if [ $length -ge 16 ]; then length_score=4; feedback+="✓ Excellent length (16)+4 points\n"; fi
    if [ $length -ge 20 ]; then length_score=5; feedback+="✓ Maximum length (20+)+5 points\n"; fi
    if [ $length -lt 8 ]; then feedback+="✗ Too short (min 8 chars)+0 points\n"; fi
    score=$((score + length_score))
    echo "   Length: $length_score/5 points"
    
    # Uppercase scoring (max: 2 points)
    local upper_score=0
    if [ $upper -ge 1 ]; then upper_score=1; feedback+="✓ Has uppercase+1 point\n"; fi
    if [ $upper -ge 3 ]; then upper_score=2; feedback+="✓ Multiple uppercase+2 points\n"; fi
    if [ $upper -eq 0 ]; then feedback+="✗ No uppercase letters+0 points\n"; fi
    score=$((score + upper_score))
    echo "   Uppercase: $upper_score/2 points"
    
    # Lowercase scoring (max: 2 points)
    local lower_score=0
    if [ $lower -ge 1 ]; then lower_score=1; feedback+="✓ Has lowercase+1 point\n"; fi
    if [ $lower -ge 3 ]; then lower_score=2; feedback+="✓ Multiple lowercase+2 points\n"; fi
    if [ $lower -eq 0 ]; then feedback+="✗ No lowercase letters+0 points\n"; fi
    score=$((score + lower_score))
    echo "   Lowercase: $lower_score/2 points"
    
    # Digits scoring (max: 2 points)
    local digits_score=0
    if [ $digits -ge 1 ]; then digits_score=1; feedback+="✓ Has numbers+1 point\n"; fi
    if [ $digits -ge 2 ]; then digits_score=2; feedback+="✓ Multiple numbers+2 points\n"; fi
    if [ $digits -eq 0 ]; then feedback+="✗ No numbers+0 points\n"; fi
    score=$((score + digits_score))
    echo "   Digits: $digits_score/2 points"
    
    # Symbols scoring (max: 4 points)
    local symbols_score=0
    if [ $symbols -ge 1 ]; then symbols_score=2; feedback+="✓ Has symbols+2 points\n"; fi
    if [ $symbols -ge 2 ]; then symbols_score=4; feedback+="✓ Multiple symbols+4 points\n"; fi
    if [ $symbols -eq 0 ]; then feedback+="✗ No symbols+0 points\n"; fi
    score=$((score + symbols_score))
    echo "   Symbols: $symbols_score/4 points"
    
    # Pattern detection (penalties)
    local pattern_penalty=0
    if [[ "$password" =~ ^[a-zA-Z]+$ ]]; then
        pattern_penalty=2
        feedback+="✗ Letters only pattern -2 points\n"
    fi
    if [[ "$password" =~ ^[0-9]+$ ]]; then
        pattern_penalty=3
        feedback+="✗ Numbers only pattern -3 points\n"
    fi
    if [[ "$password" =~ (.)\1{2,} ]]; then
        pattern_penalty=2
        feedback+="✗ Repeated characters -2 points\n"
    fi
    if [[ "$password" =~ (123|234|345|456|567|678|789) ]]; then
        pattern_penalty=2
        feedback+="✗ Sequential numbers -2 points\n"
    fi
    if [[ "$password" =~ (abc|bcd|cde|def|efg|fgh|ghi|hij|ijk|jkl|klm|lmn|mno|nop|opq|pqr|qrs|rst|stu|tuv|uvw|vwx|wxy|xyz) ]]; then
        pattern_penalty=2
        feedback+="✗ Sequential letters -2 points\n"
    fi
    
    score=$((score - pattern_penalty))
    if [ $pattern_penalty -gt 0 ]; then
        echo "   Patterns: -$pattern_penalty points"
    fi
    
    # Final score calculation
    if [ $score -lt 0 ]; then score=0; fi
    local percentage=$((score * 100 / max_score))
    
    echo ""
    echo "FINAL SCORE: $score/$max_score ($percentage%)"
    
    # Strength rating based on score
    if [ $score -le 5 ]; then
        echo "STRENGTH: VERY WEAK"
        echo "   Immediate improvement needed!"
    elif [ $score -le 9 ]; then
        echo "STRENGTH: WEAK" 
        echo "   Should be strengthened"
    elif [ $score -le 13 ]; then
        echo "STRENGTH: MODERATE"
        echo "   Acceptable for low-risk accounts"
    elif [ $score -le 16 ]; then
        echo "STRENGTH: STRONG"
        echo "   Good for most purposes"
    else
        echo "STRENGTH: VERY STRONG"
        echo "   Excellent security!"
    fi
    
    # Entropy calculation
    local charset_size=0
    if [ $upper -gt 0 ]; then charset_size=$((charset_size + 26)); fi
    if [ $lower -gt 0 ]; then charset_size=$((charset_size + 26)); fi
    if [ $digits -gt 0 ]; then charset_size=$((charset_size + 10)); fi
    if [ $symbols -gt 0 ]; then charset_size=$((charset_size + 20)); fi
    
    local entropy=0
    if [ $charset_size -gt 0 ]; then
        entropy=$(echo "l($charset_size) / l(2) * $length" | bc -l 2>/dev/null | cut -d. -f1)
        if [ -z "$entropy" ]; then entropy=0; fi
    fi
    
    echo "Estimated Entropy: ~${entropy} bits"
    
    # Crack time estimation
    if [ $entropy -le 40 ]; then
        echo "Crack Time: INSTANT (seconds)"
    elif [ $entropy -le 50 ]; then
        echo "Crack Time: Minutes to Hours"
    elif [ $entropy -le 60 ]; then
        echo "Crack Time: Days to Weeks"
    elif [ $entropy -le 70 ]; then
        echo "Crack Time: Months to Years"
    elif [ $entropy -le 80 ]; then
        echo "Crack Time: Decades"
    else
        echo "Crack Time: CENTURIES+"
    fi
    
    echo ""
    echo "FEEDBACK & RECOMMENDATIONS:"
    echo "-----------------------------"
    echo -e "$feedback"
    
    # Additional recommendations
    if [ $length -lt 12 ]; then
        echo "→ Increase length to at least 12 characters"
    fi
    if [ $upper -eq 0 ]; then
        echo "→ Add uppercase letters"
    fi
    if [ $lower -eq 0 ]; then
        echo "→ Add lowercase letters" 
    fi
    if [ $digits -eq 0 ]; then
        echo "→ Add numbers"
    fi
    if [ $symbols -eq 0 ]; then
        echo "→ Add symbols"
    fi
    if [ $percentage -ge 80 ]; then
        echo "→ Excellent password! No changes needed."
    fi
    
    echo "========================================"
    echo ""
}

# Test suite with different password types
echo "1. TESTING WEAK PASSWORDS"
echo "=========================="
weak_pwd1=$(tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 8)
check_password_with_feedback "$weak_pwd1" "Weak Password 1"

weak_pwd2=$(tr -dc 'a-z' < /dev/urandom | head -c 10)
check_password_with_feedback "$weak_pwd2" "Weak Password 2 (lowercase only)"

echo "2. TESTING MEDIUM PASSWORDS" 
echo "==========================="
medium_pwd1=$(tr -dc 'A-Za-z0-9!@#$%^&*' < /dev/urandom | head -c 12)
check_password_with_feedback "$medium_pwd1" "Medium Password 1"

medium_pwd2=$(tr -dc 'A-Za-z' < /dev/urandom | head -c 14)
check_password_with_feedback "$medium_pwd2" "Medium Password 2 (no symbols)"

echo "3. TESTING STRONG PASSWORDS"
echo "==========================="
strong_pwd1=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 16)
check_password_with_feedback "$strong_pwd1" "Strong Password 1"

strong_pwd2=$(tr -dc 'A-Za-z0-9!@#$%^&*' < /dev/urandom | head -c 18)
check_password_with_feedback "$strong_pwd2" "Strong Password 2"

echo "4. TESTING MAXIMUM STRENGTH PASSWORDS"
echo "====================================="
max_pwd1=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 24)
check_password_with_feedback "$max_pwd1" "Maximum Strength Password 1"

max_pwd2=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=[]{}|;:,.<>?/' < /dev/urandom | head -c 20)
check_password_with_feedback "$max_pwd2" "Maximum Strength Password 2"

echo "5. TESTING COMMON WEAK PATTERNS"
echo "================================"
check_password_with_feedback "password123" "Common Weak Pattern 1"
check_password_with_feedback "123456789" "Common Weak Pattern 2"
check_password_with_feedback "qwertyuiop" "Common Weak Pattern 3"

echo "SCORING SUMMARY"
echo "================"
echo "Score Ranges:"
echo " 0-5/20  : VERY WEAK - Immediate improvement needed"
echo " 6-9/20  : WEAK - Should be strengthened" 
echo "10-13/20 : MODERATE - Acceptable for low-risk accounts"
echo "14-16/20 : STRONG - Good for most purposes"
echo "17-20/20 : VERY STRONG - Excellent security"
echo ""
echo "Tips for High Scores:"
echo "• Use 12+ characters length"
echo "• Mix uppercase, lowercase, numbers, and symbols"
echo "• Avoid common words and patterns"
echo "• Use random character sequences"
