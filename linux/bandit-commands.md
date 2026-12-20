My beginner notes from OverTheWire Bandit (Levels 0–15).

1. Moving Around Folders

pwd — Shows the exact folder (directory) you are standing in right now.

ls — Lists normal files inside the current folder (hides files starting with .).

ls -a — Shows all files, including hidden files that start with ..

ls -la — Shows all files plus permissions (d = folder, - = file; r = read, w = write, x = run), owner, group, size in bytes, and date.

cd FOLDER — Steps inside a folder (Linux calls folders directories).

cd .. — Goes back one folder up.

cd \~ — Jumps straight back to your personal home folder (\~).

cd / — Goes to the very top root folder of the whole computer (like C:\\ on Windows).

2. Checking \& Reading Files Safely

wc -l FILE — Counts how many lines are inside a file before opening it.

head FILE — Peeks at just the first 10 lines so huge files do not flood your screen.

cat FILE — Prints all text inside a file (only use on readable text, not binary data files).

file FILE — Checks the real bytes inside a file to show its true type (because file extensions can lie).

strings FILE — Pulls only human-readable text out of a messy binary file.

Ctrl + C — Emergency stop button if a command freezes or floods your screen.

Ctrl + Shift + V — Pastes text inside the Linux terminal (or Right-click; Ctrl + V breaks paste in Linux).

Tab — Auto-fills long or weird filenames while typing.

./-NAME — Put ./ in front when a filename starts with - or -- so Linux knows it is a file here, not an option or keyboard input.

"NAME WITH SPACES" — Put quotes around a filename with spaces so Linux reads it as one name.

3. Making, Moving, Editing \& Locking Files

mktemp -d — Creates a safe temporary folder with a random name inside /tmp (used when your home folder is locked read-only).

cp FILE FOLDER — Copies a file into another folder.

mv OLD NEW — Renames or moves a file (useful when tools like gunzip want a .gz ending).

nano FILE — Opens a simple built-in text editor (save with Ctrl + O then Enter, close with Ctrl + X).

chmod 600 FILE — Locks a file so only you can read and write (6 = read+write for you, 0 = group blocked, 0 = everyone else blocked; SSH requires this for private keys).

4. Searching \& Filtering

find . -type f -size 100c ! -executable — Searches here and all subfolders (.) for a normal file (-type f), exact byte size (-size 100c), that is not runnable (! -executable).

find / -user USER -group GROUP -size 100c — Searches the entire server (/) for a file matching owner, group, and exact byte size.

2>/dev/null — Hides noisy "Permission denied" errors by sending them into Linux's trash bin (/dev/null).

grep "WORD" FILE — Works like Ctrl + F: reads line by line and prints only lines containing "WORD".

sort FILE — Sorts lines so matching lines sit right next to each other (needed before uniq).

uniq -u — Checks neighboring lines and prints only lines that appear once.



5. Connecting Commands \& Saving Output

| — Pipe: sends the left command's output straight into the right command in memory (saves nothing to disk).

; — Semicolon: runs two separate commands one after another with no data passed between them.

> — Redirect: saves a command's screen output into a file on disk.



6. Decoding \& Unpacking Files

base64 -d FILE — Decodes Base64 text (often uses A–Z, a–z, 0–9, +, /, and ends with = or ==).

tr 'A-Za-z' 'N-ZA-Mn-za-m' — Swaps every letter 13 spots around the alphabet circle (ROT13); A-Z is shorthand for all letters.

xxd -r FILE > OUT.bin — Reverses a hexdump text file back into real binary bytes so unpack tools can open it.

gunzip FILE.gz — Unpacks a gzip file (needs a g in front, not unzip, and needs .gz at the end).

bunzip2 FILE — Unpacks a bzip2 file (creates a .out file if no original name is stored).

tar -xf FILE — Extracts (-x) a POSIX tar archive from a file (-f) even if the filename extension is wrong.



7. Connecting to Servers \& Ports

ssh USER@HOST -p PORT — Connects safely to a remote Linux server; -p picks the port door (default is 22).

ssh -i KEYFILE USER@HOST -p PORT — Logs in using a private key file (lock-and-key pair, never sent over the internet) instead of typing a password.

exit — Logs out of the remote server and returns to your own device.

nc HOST PORT — Netcat: opens a plain, unencrypted text connection to a port (like http://); localhost means this same computer.

openssl s\_client -connect HOST:PORT — Opens an encrypted SSL/TLS connection to a port (like https://); uses a colon : between host and port.

