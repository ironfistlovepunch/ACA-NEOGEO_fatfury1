REM fatfury1
REM SROM
copy 21EE2E 033-s1.s1
copy /b 033-s1.s1+

REM MROM PROM
romcutter 1E7F87 033-m1.m1 0 20000

romcutter 1E7F87 033-p1.p1 20000 80000
romcutter 1E7F87 033-p2.p2 A0000 20000
REM romcutter 1E7F87 033-s1.s1 C0000 20000

REM PROM
REM romcutter 1EFCC6 033-p1.p1 0 80000
REM romcutter 1EFCC6 033-p2.p2 80000 80000

REM VROM
romcutter 45EE7C 033-v1.v1 0 100000
romcutter 45EE7C 033-v2.v2 100000 100000

REM CROM
copy /b 271CE0+2F4C78 crom12
BSwap.exe d B crom12 oddeven.txt 033-c1.c1 033-c2.c2
copy /b 36FB78+3E3A70 crom34
BSwap.exe d B crom34 oddeven.txt 033-c3.c3 033-c4.c4

REM delete
del crom12,crom34

REM compress
powershell Compress-Archive 033*.* -Force -DestinationPath fatfury1.zip

copy fatfury1.zip romcenter