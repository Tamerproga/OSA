# Lab 8 — Bandit 0-12, and your first bash script

Pair: Tamerlan (Solo) · Date: 07.12.2026

## Bandit Levels 0-12

*   **Level 0 -> 1:** `cat readme`
    *   *Reasoning:* Connected via SSH using the provided credentials. Used `ls` to see a file named `readme`, then `cat` to print its contents.
*   **Level 1 -> 2:** `cat ./-`
    *   *Reasoning:* The file was named `-`. Using `cat -` makes the terminal wait for standard input. Using `./-` explicitly tells `cat` to read the file in the current directory.
*   **Level 2 -> 3:** `cat "./--spaces in this filename--"`
    *   *Reasoning:* The filename starts and ends with -- and contains spaces, so ./ stops cat from reading it as an option and the quotes keep it as one argument.
*   **Level 3 -> 4:** `ls -la inhere` then `cat inhere/...Hiding-From-You`
    *   *Reasoning:* The file was hidden. `ls -la` lists all files, including hidden ones (starting with a dot). Then `cat` was used on the exact hidden filename.
*   **Level 4 -> 5:** `file inhere/*`
    *   *Reasoning:* The directory had multiple files with strange names. The `file` command identified which one was ASCII text. Then I used `cat` on that specific file.
*   **Level 5 -> 6:** `find inhere -type f -size 1033c`
    *   *Reasoning:* Used `find` to search for a regular file (`-type f`) exactly 1033 bytes in size (`-size 1033c`). Then `cat` the resulting file.
*   **Level 6 -> 7:** `find / -user bandit7 -group bandit6 -size 33c 2>/dev/null`
    *   *Reasoning:* Searched the entire filesystem (`/`) for a file owned by user `bandit7`, group `bandit6`, and 33 bytes in size. Redirected stderr to `/dev/null` to hide "Permission denied" errors. Then I used `cat` on the path it printed.
*   **Level 7 -> 8:** `grep "millionth" data.txt`
    *   *Reasoning:* The file was large, but the password was on the line containing the word "millionth". `grep` filters the file for that specific string.
*   **Level 8 -> 9:** `sort data.txt | uniq -u`
    *   *Reasoning:* The file contained many duplicate lines. `sort` ordered them, and `uniq -u` printed only the lines that appeared exactly once.
*   **Level 9 -> 10:** `strings data.txt | grep "="`
    *   *Reasoning:* The file was binary data. `strings` extracted human-readable text, and `grep "="` found the line with the password format.
*   **Level 10 -> 11:** `base64 -d data.txt`
    *   *Reasoning:* The file contents were base64 encoded. The `-d` flag decodes the data.
*   **Level 11 -> 12:** `tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt`
    *   *Reasoning:* The text was encrypted with ROT13. `tr` translates characters, shifting them by 13 positions in the alphabet.
*   **Level 12 -> 13:** `cd "$(mktemp -d)" && xxd -r ~/data.txt > data.bin` (then unzipped repeatedly)
    *   *Reasoning:* The home directory is not writable, so I worked in a temporary directory. The file was a hex dump. `xxd -r` reversed it into a binary file. I then used `file` repeatedly to check the compression type and extracted it using `gzip -d`, `bzip2 -d`, `tar xf`, etc., until I got the text file.

## The Script
The script `scripts/bandit.sh` connects to the Bandit server. It takes the level number as an argument.
- It refuses to run if the argument is missing (checks with `$# -ne 1`).
- It refuses to run if the argument is not a number (checks with `=~ ^[0-9]+$`).
- It passes ShellCheck with no findings (exit code 0).
- Error messages go to stderr, and the script uses `set -euo pipefail`.
