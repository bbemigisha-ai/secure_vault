#!/bin/bash

VAULT_DIR="/secure_vault"
SECRETS="$VAULT_DIR/secrets.txt"
LOGS="$VAULT_DIR/logs.txt"

while true; do
	echo
	echo "==== Secure Vault Menu==="
	echo "1. Add Secret"
	echo "2. Update secret"
	echo "3. Add Log Entry"
	echo "4. Access Keys"
	echo "5. Exit"
	read -p "Choose an option: " CHOICE

	case $CHOICE in
		1)
			read -p "Enter new secret: " SECRET
			echo "$SECRET" >> "$SECRETS"
			echo "Secret added"
			;;
		2)
			read -p "Enter secret to replace: " OLD
		        read -p "Enter new secret: " NEW
	       	        if grep -q "$OLD" "$SECRETS" ; then
				sed -i "s/$OLD/$NEW/g" "$SECRETS"
				echo "Secret updated"
			else
				echo "No match found"
			fi
			;;
		3)
			echo "$(date '+%Y-%m-%d %H:%M:%S') - Log entry added" >> "$LOGS"
			echo "Log entry added"
			;;
		4)
			echo "Access denied"
			;;
		5)
			echo "Exiting vault operations"
			break
			;;
		*)
			echo "Invalid option."
			;;
	esac
done

