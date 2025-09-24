# cPanel IMAP Server Migration Project

## Overview
This project provides a complete solution for migrating company email from one cPanel-based IMAP server to another, ensuring zero data loss and minimal downtime.

## Features
- Preserves all mailbox data including sub-folders, flags, and read/unread status
- Maintains message dates and folder hierarchies
- Minimal MX record downtime during cut-over
- Compatible with Outlook desktop and mobile mail apps
- Comprehensive testing and verification steps
- Rollback procedures included

## Prerequisites
- Root/SSH access to both source and destination cPanel servers
- cPanel account credentials for each server
- List of mailboxes to migrate
- imapsync tool installed (see Installation)

## Installation
1. Install imapsync on your local machine:
   ```bash
   brew install imapsync
   ```

2. Ensure Perl and required modules are installed (usually included with imapsync)

## Configuration
Edit `migration.sh` with your server details:
- SOURCE_HOST: IP/hostname of source server
- SOURCE_USER: cPanel username on source
- SOURCE_PASS: cPanel password on source
- DEST_HOST: IP/hostname of destination server
- DEST_USER: cPanel username on destination
- DEST_PASS: cPanel password on destination
- MAILBOXES: Array of email addresses to migrate

## Migration Process
1. **Preparation Phase**
   - Backup source server data
   - Verify destination server readiness
   - Schedule during low-traffic window

2. **Migration Phase**
   - Run `./migration.sh` to sync all mailboxes
   - Monitor progress and logs

3. **DNS Update Phase**
   - Update MX records to point to new server
   - Wait for DNS propagation (typically 24-48 hours)

4. **Testing Phase**
   - Verify mailbox counts match
   - Test Outlook and mobile client connections
   - Send test emails

5. **Go-Live Phase**
   - Confirm all users can access mail
   - Monitor for any issues

## Rollback Procedure
If issues arise post-migration:
1. Revert MX records to original server
2. Use imapsync in reverse to sync any new mail back
3. Investigate and resolve root cause before retrying

## Monitoring and Logs
- imapsync provides detailed logs for each mailbox
- Check server logs for any connection issues
- Monitor disk space on destination server

## Security Considerations
- Store credentials securely (consider using environment variables)
- Use SSL/TLS for all IMAP connections
- Limit script access to authorized personnel

## Support
For issues or questions, refer to:
- imapsync documentation: https://imapsync.lamiral.info/
- cPanel migration guides
- Server administrator contacts

## Acceptance Criteria Verification
- [ ] All mailboxes migrated with correct message counts
- [ ] Folder structures preserved
- [ ] Message dates and flags intact
- [ ] DNS propagation complete
- [ ] Client connections working without reconfiguration
- [ ] Hand-off documentation provided