
--change quota
ALTER USER USER2 QUOTA 10M ON USERS;

--lock then unlock
ALTER USER USER2 ACCOUNT LOCK;
ALTER USER USER2 ACCOUNT UNLOCK;

--Current session info
SHOW USER;
SELECT username, sid, serial#
FROM   v$session
WHERE  sid = SYS_CONTEXT('USERENV', 'SID');
