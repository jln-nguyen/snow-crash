The goal was to exploit a vulnerability in the level03 binary, which has SUID permissions, to execute a command as a higher-privileged user and retrieve the flag.

Vulnerability Analysis
By running the strings command on the binary, we identified a critical weakness:

The binary calls system() to execute a command.

The command being executed is: /usr/bin/env echo Exploit me.

The Flaw: Instead of using an absolute path for echo (e.g., /bin/echo), the program uses /usr/bin/env echo. This tells the system to look for the first executable named echo found in the directories listed in the user's PATH environment variable.

Exploit Steps
Craft a Malicious Script:
We created a fake echo binary in /tmp that actually executes the flag retrieval command.

echo "/bin/getflag" >> /tmp/echo
/bin/chmod +x /tmp/echo
Manipulate the PATH:
We need to trick the level03 binary into finding our malicious echo before the real one. We do this by prepending /tmp to the PATH variable.

PATH=/tmp
Execute the Binary:
When running ./level03, the system() call triggers env echo. Because /tmp is now at the start of the PATH, the system executes our script at /tmp/echo with the privileges of the binary's owner.
