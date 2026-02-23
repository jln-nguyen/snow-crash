# Level00

we try the following command:
```
ls -la
```
but we find nothing interesting here, so we search for all files owned by level00 (nothing interesting here) and flag00
```
find / -user flag00 2>/dev/null
/usr/sbin/john
/rofs/usr/sbin/john
```
*Use command to find files attached to the user "flag00" 
And "2>/dev/null" to redirect errors to null fd*

```
cat /usr/sbin/john
cdiiddwpgswtgt
```

Then use [decoder](https://www.dcode.fr/cipher-identifier) to find the type of encryption and decrypt the password.\
The encryption method is the Cipher Disk/Wheel and so the password of flag00 is :
```
nottoohardhere
```

And our token for passing to the next level:
```
flag00@SnowCrash:~$ getflag
Check flag.Here is your token : x24ti5gi3x0ol2eh4esiuxias
```
