#!/bin/bash

VAULT_DIR="/secure_vault"
REPORT="$VAULT_DIR/vault_report.txt"

echo "Vault Monitoring Report" > "$REPORT"
echo "=======================" >> "$REPORT"

for FILE in "$VAULT_DIR"/*; do
	NAME=$(basename "$FILE")
	SIZE=$(stat -c %s "$FILE")
	MODIFIED=$(stat -c %y "$FILE")
	PERM=$(stat -c %a "$FILE")
	 
	echo >> "$REPORT"
	echo "File: $NAME" >> "$REPORT"
	echo "Size: $SIZE bytes" >> "$REPORT"
	echo "Last Modified: $MODIFIED " >> "$REPORT"
	echo "Permissions: $PERM" >> "$REPORT"
	
	if [ "$PERM" -gt 644 ]; then
		echo "SECURITY RISK DETECTED" >> "$REPORT"
	fi
done

echo "Vault monitoring report created at $REPORT"
