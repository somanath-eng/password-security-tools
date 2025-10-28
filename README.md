A collection of bash scripts for generating and analyzing secure passwords.

## Tools Included

### 1. password-generator.sh
- Generates passwords at multiple complexity levels
- Weak, Medium, Strong, and Maximum security levels

### 2. password-scoring-tool.sh 
- Detailed password strength analysis
- 20-point scoring system with feedback
- Character analysis and crack time estimates

### 3. strong-password-generator.sh
- Follows password best practices
- Optimal character distribution
- Best practices validation

## Usage

```bash
# Generate passwords
./strong-password-generator.sh

# Test password strength  
echo "YourPassword123!" | ./password-scoring-tool.sh

# Quick generation
./password-generator.sh
