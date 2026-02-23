# Level01

We find nothing with ```ls -la``` and ```find / -user flag01```\

We try to ```cat /etc/passwd``` :
```
flag01:42hDRfypTqqnw:3001:3001::/home/flag/flag01:/bin/bash
```

An entry in the /etc/passwd file has the following form:\
```Name:Password:UserID:PrincipleGroup:Gecos:HomeDirectory:Shell```

The password is encrypted so we need to use an external software such as **John the Ripper**.\
> John the Ripper is a fast password cracker.

We install the software in a specific environment (docker in our case) and use the following commands, copy the line of /etc/passwd in a file name passwd and do
the followings commands :
```
./john passwd
./john --show passwd
```
it shows the cracked password :
```
abcdefg
```

And our token for passing to the next level:
```
flag01@SnowCrash:~$ getflag
Check flag.Here is your token : f2av5il02puano7naaf6adaaf
```