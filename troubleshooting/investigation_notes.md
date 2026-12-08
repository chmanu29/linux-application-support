# Application Troubleshooting

## Issue 1: Database Connection Failure

Problem:
Application logs show database connection failed.

Investigation:
1. Check application logs.
2. Search ERROR entries.
3. Check database service status.
4. Review related log entries.

Linux Commands:
- cat
- grep
- tail
- systemctl
- ps

Expected Result:
Identify the possible cause of application failure.

Status: Investigation started.

## Investigation Findings

1. Application log contains database connection failure.
2. MySQL service check: mysql.service not found.
3. MySQL port check: No listener found on port 3306.

Conclusion:
MySQL service and port are not available in the current Ubuntu environment.
The exact application failure root cause is not confirmed.

Status: Investigation completed with limited environment.

## Issue 3: Application Port Conflict (Port 8080)

Problem:
Unable to start a new application server because port 8080 is already in use.

Investigation:
1. Checked port 8080 using ss.
2. Identified an existing Python process listening on port 8080.
3. Identified the process ID (PID 5971).
4. Attempted to start another server and received:
   OSError: [Errno 98] Address already in use

Resolution:
Stopped the existing process using its PID:
kill 5971

Verification:
Checked port 8080 again using ss.

Linux Commands:
- ss -tulnp
- grep
- curl
- kill

Status: Existing server process terminated.
