#!/bin/bash

VAULT_DIR="/secure_vault"
mkdir -p "$VAULT_DIR"

echo "Welcometo the Keys Vault" > "$VAULT_DIR/keys.txt"
echo "Welcome to the Secrets Vault" > "$VAULT_DIR/secrets.txt"
echo "Welcome to the Logs Vault" > "$VAULT_DIR/logs.txt"

echo "Setup completed successfully"

ls -l "$VAULT_DIR"
