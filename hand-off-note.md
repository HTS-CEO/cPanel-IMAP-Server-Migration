# Migration Hand-off Note

## Project Summary
Company email migration from cPanel server at 192.168.1.1 to new cPanel server at 192.168.1.2 completed successfully on [DATE].

## What Was Migrated
- All user mailboxes with full message history
- Folder structures and sub-folders preserved
- Message flags (read/unread, starred, etc.) maintained
- Message dates and timestamps intact
- Total mailboxes migrated: [COUNT]

## Changes Made
- MX records updated to point to new server IP: 192.168.1.2
- DNS propagation completed - all mail now flows to new server
- No client reconfiguration required beyond password refresh if prompted

## Post-Migration Status
- [ ] All mailboxes accessible
- [ ] Message counts verified (source vs destination)
- [ ] Outlook clients connecting successfully
- [ ] Mobile apps (iOS/Android) working
- [ ] Test emails sent/received
- [ ] No mail loss reported

## User Instructions
Users should:
1. Check email client connections
2. Refresh passwords if authentication prompts appear
3. Verify recent emails are present
4. Report any missing folders or messages immediately

## Monitoring Period
Monitor for 48 hours post-migration for:
- Mail delivery issues
- Client connection problems
- User-reported discrepancies

## Rollback Procedure (If Needed)
If critical issues arise requiring rollback:

1. **Immediate Action**: Revert MX records to original IP (192.168.1.1)
   - DNS TTL was set to 300 seconds for faster propagation
   - Changes take effect within 5-10 minutes globally

2. **Data Sync Back**: If new mail arrived during migration window:
   ```bash
   # Run reverse sync for affected mailboxes
   imapsync --host1 192.168.1.2 --user1 $MAILBOX --password1 $DEST_PASS \
            --host2 192.168.1.1 --user2 $MAILBOX --password2 $SOURCE_PASS \
            --ssl1 --ssl2 --syncinternaldates --addheader
   ```

3. **Investigation**: Review migration logs for root cause
   - Check `/var/log/maillog` on both servers
   - Verify imapsync output for errors

4. **Resolution**: Fix identified issues before re-attempting migration

## Contact Information
- Migration Lead: [YOUR NAME]
- Technical Support: [CONTACT INFO]
- Emergency Rollback: [PHONE/EMAIL]

## Next Steps
- Monitor user feedback for 1 week
- Archive migration logs and scripts
- Document lessons learned for future migrations
- Schedule follow-up review in 30 days

## Acceptance Confirmation
Migration meets all criteria:
- [ ] Mailbox mirroring complete
- [ ] Minimal downtime achieved
- [ ] Client compatibility verified
- [ ] Rollback procedures documented

Signed: ___________________________ Date: __________