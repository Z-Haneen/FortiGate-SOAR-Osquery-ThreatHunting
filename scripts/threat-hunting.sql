-- 1. Privilege Escalation Audit: Detect processes running with root privileges (UID 0)
SELECT pid, name, path, cmdline, uid 
FROM processes 
WHERE uid = 0;

-- 2. Backdoor & C2 Detection: Map active listening ports to their parent executable binaries
SELECT l.port, l.protocol, l.address, p.name, p.path, p.pid 
FROM listening_ports l 
JOIN processes p ON l.pid = p.pid 
WHERE l.address != '127.0.0.1';

-- 3. Persistence Audit: Inspect scheduled cron jobs for unauthorized recurring tasks
SELECT command, path, minute, hour, day_of_month 
FROM crontab;

-- 4. Active Network Connections: Check established outbound sessions
SELECT pid, local_address, local_port, remote_address, remote_port, state 
FROM process_open_sockets 
WHERE state = 'ESTABLISHED';
