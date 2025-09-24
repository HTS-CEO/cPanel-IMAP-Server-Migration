#!/bin/bash

# cPanel IMAP Server Migration Script
# This script uses imapsync to migrate mailboxes from source to destination cPanel server
# Preserves folders, flags, read/unread status, and message dates

# Configuration - Update these with actual values
SOURCE_HOST="192.168.1.1"
SOURCE_USER="sourceuser"
SOURCE_PASS="yyyy"
DEST_HOST="192.168.1.2"
DEST_USER="destuser"
DEST_PASS="bbbb"

# List of mailboxes to migrate (one per line, e.g., user1@example.com)
MAILBOXES=(
    "user1@example.com"
    "user2@example.com"
    # Add more mailboxes here
)

# Function to migrate a single mailbox
migrate_mailbox() {
    local mailbox=$1
    echo "Starting migration for $mailbox"

    imapsync \
        --host1 $SOURCE_HOST \
        --user1 $mailbox \
        --password1 $SOURCE_PASS \
        --host2 $DEST_HOST \
        --user2 $mailbox \
        --password2 $DEST_PASS \
        --ssl1 \
        --ssl2 \
        --syncinternaldates \
        --nofoldersizes \
        --skipsize \
        --delete2 \
        --expunge2 \
        --addheader \
        --automap \
        --regextrans2 's/INBOX\.//'

    if [ $? -eq 0 ]; then
        echo "Migration completed successfully for $mailbox"
    else
        echo "Migration failed for $mailbox"
        return 1
    fi
}

# Main migration process
echo "Starting cPanel IMAP Migration"
echo "Source: $SOURCE_HOST"
echo "Destination: $DEST_HOST"
echo "Mailboxes to migrate: ${#MAILBOXES[@]}"

for mailbox in "${MAILBOXES[@]}"; do
    migrate_mailbox "$mailbox"
    if [ $? -ne 0 ]; then
        echo "Error migrating $mailbox. Continuing with next..."
    fi
done

echo "Migration process completed. Please verify results."