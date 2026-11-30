# Lab 7 — CLI dojo

Pair: Tamerlan (Solo) · Started: 16:52 · Finished: 18:05

| # | Challenge | Command | Time |
|---|-----------|---------|------|
| 1 | Print the current folder | cd | 16:53 |
| 2 | Create C:\dojo\a\b\c with one command | mkdir C:\dojo\a\b\c | 16:55 |
| 3 | Write today's date into C:\dojo\info.txt | date /t > C:\dojo\info.txt | 16:57 |
| 4 | Add the computer name to the end of that file, then print it | echo %COMPUTERNAME% >> C:\dojo\info.txt && type C:\dojo\info.txt | 17:00 |
| 5 | Print your home folder and computer name from environment variables | echo %USERPROFILE% %COMPUTERNAME% | 17:03 |
| 6 | List every .exe in System32 whose name starts with "net" | dir C:\Windows\System32\net*.exe | 17:06 |
| 7 | Count the .dll files in System32 | dir C:\Windows\System32\*.dll | find /c ".dll" | 17:10 |
| 8 | Show only your IPv4 address and default gateway lines | ipconfig | findstr /i "IPv4 Gateway" | 17:13 |
| 9 | Show the MAC address of your network adapter | getmac | 17:15 |
| 10 | Ping your default gateway exactly two times | ping -n 2 192.168.64.1 | 17:18 |
| 11 | Find the IP address of ubuntu.com and which DNS server answered | nslookup ubuntu.com | 17:22 |
| 12 | Show the route to 8.8.8.8 without name lookups | tracert -d 8.8.8.8 | 17:27 |
| 13 | Show which PID is listening on port 135 | netstat -ano | findstr :135 | 17:32 |
| 14 | Turn that PID into a program name | tasklist /fi "PID eq 1104" | 17:36 |
| 14 | Turn that PID into a program name | tasklist /fi "PID eq 1104" | 17:36 |
| 15 | Start Notepad, then end it from the command line | start notepad && taskkill /im notepad.exe /f | 17:40 |
| 16 | List every svchost.exe with the services running inside it | tasklist /svc /fi "imagename eq svchost.exe" | 17:44 |
| 17 | List files in C:\Windows\Logs changed in the last 7 days | forfiles /p C:\Windows\Logs /s /d -7 | 17:48 |
| 18 | Show when this machine last booted (Admin) | systeminfo | findstr "Boot Time" | 17:52 |
| 19 | Mirror C:\dojo to C:\dojo-copy, skip *.txt, write log | robocopy C:\dojo C:\dojo-copy /e /xf *.txt /log:C:\dojo\rb.log | 17:56 |
| 20 | Check protected system files without repairing (Admin) | sfc /verifyonly | 18:02 |

## Read the help
- **17:** I read `forfiles /?`. The switch `/s` includes subdirectories, and `/d -7` selects files modified in the last 7 days.
- **19:** I read `robocopy /?`. `/e` mirrors subdirectories, `/xf *.txt` excludes text files, and `/log:file` writes the output to a log file.

## Five hardest
I chose challenges 13, 17, 18, 19, and 20. The raw terminal outputs are saved in `evidence/output-for-five-hardest.txt`.

## What did not work the first time
When trying to count `.dll` files for Challenge 7, I initially used `dir | find /c ".dll"`, which counted all lines including the drive header and totals. To fix this, I ran `dir C:\Windows\System32\*.dll | find /c ".dll"` to get just the number of files. Also, for Challenge 15, `taskkill notepad.exe` failed because I forgot the `/im` switch. I corrected it to `taskkill /im notepad.exe /f`.

## AI use
none
