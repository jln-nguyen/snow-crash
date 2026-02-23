# Level09

```c
level09@SnowCrash:~$ ls -la
total 24
dr-x------ 1 level09 level09  140 Mar  5  2016 .
d--x--x--x 1 root    users    340 Aug 30  2015 ..
-r-x------ 1 level09 level09  220 Apr  3  2012 .bash_logout
-r-x------ 1 level09 level09 3518 Aug 30  2015 .bashrc
-rwsr-sr-x 1 flag09  level09 7640 Mar  5  2016 level09
-r-x------ 1 level09 level09  675 Apr  3  2012 .profile
----r--r-- 1 flag09  level09   26 Mar  5  2016 token
level09@SnowCrash:~$ ./level09 
You need to provied only one arg.
level09@SnowCrash:~$ ./level09 token 
tpmhr
level09@SnowCrash:~$ cat token 
f4kmm6p|=�p�n��DB�Du{��
level09@SnowCrash:~$ ./level09 `cat token`
f5mpq;v�E��{�{��TS�W�����
```
We can see that the binary need an argument, and that is a string, not a file, but for now nothing relevant as a password or a flag.\
We try to takes a look inside the binary using 'strings':
```
level09@SnowCrash:~$ strings level09 
...
You should not reverse this
...
```
The only strings relevant is this one.\
So we try to understand how the binary works by doing some tests:
```
level09@SnowCrash:~$ ./level09 a
a
level09@SnowCrash:~$ ./level09 aa
ab
level09@SnowCrash:~$ ./level09 aaa
abc
level09@SnowCrash:~$ ./level09 aaa
abc
level09@SnowCrash:~$ ./level09 aaaa
abcd
level09@SnowCrash:~$ ./level09 aaaaa
abcde
level09@SnowCrash:~$ ./level09 aaaaaa
abcdef
level09@SnowCrash:~$ ./level09 aaaaaaa
abcdefg
level09@SnowCrash:~$ ./level09 aaaaaaaa
abcdefgh
level09@SnowCrash:~$ ./level09 1
1
level09@SnowCrash:~$ ./level09 11
12
level09@SnowCrash:~$ ./level09 111
123
level09@SnowCrash:~$ ./level09 1111
1234
```
We can figure now how the binary works, and now write a scripts that do the reverse of the binary.\
The binary add to the character its position in the string to its ASCII VALUE. For exemple:
```
./level09 aaa  
str = aaa
str[0] = a -> a + 0 = a
str[1] = a -> a + 1 = b
str[2] = a -> a + 2 = c
rsult = abc
```
So we need to substract its position for retrieving the original value:
```
cat script.py 
f = open("token", "rb").read().strip()
print("".join([chr(f[i] - i) for i in range(len(f))]))%
python3 script.py 
f3iji1ju5yuevaus41q1afiuq
```
```
level09@SnowCrash:~$ su flag09
Password: 
Don't forget to launch getflag !
flag09@SnowCrash:~$ getflag
Check flag.Here is your token : s5cAJpM8ev6XHw998pRWG728z
```