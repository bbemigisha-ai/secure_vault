#!/bin/bash

VAULT_DIR="/secure_vault"
if [ ! -d "$VAULT_DIR" ]; then
	echo "Error:directory does not exist"
fi

update_permission() {
FILE=$1
DEFAULTPERM=$2

echo
echo "Current permission for $(basename $FILE):"
ls -l "$FILE"
read -p "Do you want to to update the permission? (y/n)" ANSWER

if [ -z "$ANSWER" ]; then
	chmod "$DEFAULTPERM" "$FILE"
	echo "Default permission $DEFAULTPERM applied"
elif [ "$ANSWER" = "y" ]; then
	read -p "Enter new permission: " NEWPERM
	if [[ "$NEWPERM" =~ ^[0-7]{3}$ ]]; then
	chmod "$NEWPERM" "$FILE"
	echo "Permission updated to $NEWPERM"
else 
	echo "Invalid Permission"
	fi

else
	echo "Permission unchanged"
fi
}

#apply permissions
update_permission "$VAULT_DIR/keys.txt" 600
update_permission "$VAULT_DIR/secrets.txt" 640
update_permission "$VAULT_DIR/logs.txt" 644

#display final permissions
echo
echo "Final file permissions"
ls -l "$VAULT_DIR"
