# Step 3 — Bash Scripting Notes (Beginner Log)

My hands-on notes from building my first Bash scripts in WSL Ubuntu (`~/bash-practice`). Includes every concept in simple words, every mistake I hit, and how I understood and fixed it.

---

## 1. What Is a Bash Script (`.sh`)?

Think of a `.sh` file like a **recipe** or a **to-do list** for your computer.

- **Without a script:** You type `date`, then `pwd`, then `ls` one by one every single time.
- **With a script:** You save those exact commands inside a plain text file ending in `.sh` once, then run **one command** (`./info.sh`) and Linux runs all of them top to bottom automatically.
- **`.sh`** means **sh**ell script (just like `.txt` means text file or `.jpg` means photo).
- **`#!/bin/bash`** at line 1 tells Linux: *"Read this file using Bash."*

My very first script (`info.sh`):
```bash
#!/bin/bash
date
pwd
ls
```

---

## 2. Folder & Terminal Shortcuts I Learned

- **`mkdir bash-practice`** then **`cd bash-practice`** — simple 2-line way to make a folder and go inside it.
- **`mkdir -p ~/bash-practice && cd ~/bash-practice`** — 1-line shortcut version of the same thing:
  - **`-p`** = don't show an error if the folder already exists.
  - **`~/`** = shortcut for my **home folder** (`/home/ajay`).
  - **`&&`** = *"if the first command worked, run the next command right away."*
- **`echo`** — prints text back onto the screen (like an echo repeating what you say).
  - `echo hello` prints `hello`
  - `echo ~` prints `/home/ajay` (this proved `~` is literally `/home/ajay`, same as `pwd`!)
- **`Tab` key** — auto-fills filenames so I don't make spelling mistakes.
- **Checking files in other folders:** I can give a **full path** starting with `/` (like `/etc/passwd`) instead of only a filename in the current folder. *(Note: don't type `~/...` into `read` prompts because `read` treats `~` as a plain text character.)*

---

## 3. Permissions & Reading `ls -l` / `ls -al`

When I ran `ls -l`, I saw:
```text
-rw-r--r-- 1 ajay ajay 24 Dec 21 13:30 info.sh
```

What every piece means:
- **`-rw-r--r--`** — permissions (`r` = read, `w` = write/edit, `x` = run/execute):
  - 1st symbol: **`-`** = normal file, **`d`** = folder (directory)
  - Next 3 (`rw-`): what the **owner** can do
  - Next 3 (`r--`): what the **group** can do
  - Last 3 (`r--`): what **everyone else** can do
- **Why does `ajay` show up twice (`ajay ajay`)?**
  - **1st `ajay`** = the **owner** (my user account).
  - **2nd `ajay`** = the **group** (Linux automatically creates a personal group with the same name as my user).
- **`24`** — file size in bytes.
- **`Dec 21 13:30`** — last saved date and time.
- **`ls -al`** — also shows hidden items:
  - **`.`** = this current folder.
  - **`..`** = parent folder (one level up).

### Why `chmod +x` Is Required
- For **security**, Linux treats every new file as plain text so a random file can't secretly run itself.
- **`chmod`** = **ch**ange **mod**e (change permissions).
- **`+x`** = add the **eXecute** (`x`) permission so the file is allowed to run.
- After `chmod +x info.sh`, `-rw-r--r--` turned into **`-rwxr-xr-x`**.
- **Important difference for `x`:**
  - On a **folder (`d`)**, `x` means *"allowed to `cd` inside it."*
  - On a **file (`-`)**, `x` means *"allowed to run it as a program."*

*(Once a file already has `+x`, I don't need to run `chmod +x` again after editing it.)*

---

## 4. Saving User Input (`read` + `$`)

```bash
#!/bin/bash
read -p "Type your name: " name
echo "Hello $name"
```
- **Variable** — a labeled box that remembers text (like `name`, `file`, `url`).
- **`read`** — pauses and waits for the user to type something.
- **`-p`** — **p**rompt (shows the question right before waiting).
- **`$name`** — **`$`** opens the box and grabs the saved value.
  - Without `$`: `echo "Hello name"` literally prints `Hello name`.
  - With `$`: `echo "Hello $name"` prints `Hello Ajay`.

---

## 5. Making Decisions (`if` / `else` / `fi`)

Used in [`check.sh`](./check.sh):
```bash
if [ -f "$file" ]; then
  echo "YES, $file exists!"
  ls -lh "$file"
else
  echo "NO, $file not found."
fi
```
- **`if [ -f "$file" ]; then`** — IF a real **f**ile with that name exists, THEN run the lines below. *(Must keep spaces right after `[` and right before `]`.)*
- **`ls -lh "$file"`** — shows full details (`-l`) with **h**uman-readable size (`-h`, like `2.3K` instead of `2345`).
- **`else`** — otherwise (if not found), run the backup message.
- **`fi`** — closes the `if` block (`if` spelled backwards).

---

## 6. Checking URLs with `curl`

Used in [`url_check.sh`](./url_check.sh):
```bash
status=$(curl -s -o /dev/null -w "%{http_code}" "$url")
```
- **`curl`** — fetches a website straight from the terminal (like a browser with no screen).
- **`-s`** — **s**ilent (hides the messy loading bar).
- **`-o /dev/null`** — throws the webpage HTML into Linux's trash can (`/dev/null`) so output stays clean.
- **`-w "%{http_code}"`** — **w**rites only the HTTP reply number.
- **`$( ... )`** — runs the command inside and saves its answer into the variable `status`.
- **`if [ "$status" = "000" ]`** — `000` means the site could not be reached at all.

### HTTP Status Codes & Security Lessons I Saw
- **`http://` vs `https://`:**
  - `http://` is like a **postcard** (anyone on the Wi-Fi can read it).
  - `https://` is like a **locked envelope** (encrypted so others can't read it).
- **`200`** — OK (site is alive and loaded directly).
- **`301`** — Permanent Redirect! When I typed a domain **without `https://`**, `curl` knocked on the unlocked `http://` door and the server redirected to `https://` — a good security sign!
- **`403`** — Forbidden (server is alive and heard me, but says *"Access denied — you're not allowed in!"* — common on protected routes or when scripts/bots get blocked).
- **`000`** — Could not connect at all.

*(Tip: use `curl -sI http://example.com` to peek at headers like `Location:`.)*

---

## 7. Where I Got Stuck & How I Fixed It

| What happened | Why it happened | How I fixed / understood it |
| :--- | :--- | :--- |
| `chmod: cannot access 'hello.sh': No such file or directory` | I saved the file as `Hello.sh` (capital `H`) and ran `chmod` on `hello.sh`. | Linux is **case-sensitive** (`Hello.sh` ≠ `hello.sh`). Used `chmod +x Hello.sh`. |
| Saw `x` in `ls -al` before running `chmod +x info.sh` | `.` and `..` showed `drwxr-xr-x`, which confused me. | First letter **`d`** = folder (`x` means can enter); **`-`** = file (`info.sh` didn't have `x` yet). |
| `info.sh: command not found` | I ran `info.sh` without `./`. | Without `./`, Linux only searches built-in commands. **`./info.sh`** means *"run the file in this current folder."* |
| `NO,INfo.sh not found.` | Typed `INfo.sh` instead of `info.sh`. | Case sensitivity again — `info.sh` worked right after. |
| `./url_chech.sh: No such file or directory` | Typo: `chech` instead of `check`. | Fixed spelling to `./url_check.sh` — learned to press **`Tab`** to auto-fill filenames! |
| `url_check.sh` said `NO, could not reach` on a working URL | Ran `cat url_check.sh` and spotted **`"%url"`** instead of **`"$url"`** on line 3. | `$` opens a variable box (`$url`). `%` is only for `curl`'s `%{http_code}`. Fixed 1 character and it returned `200`, `301`, and `403`! |

---

## 8. Scripts in This Folder

1. **[`check.sh`](./check.sh)** — asks for a filename or full path, checks if it exists (`-f`), and prints its permissions and human-readable size (`ls -lh`).
2. **[`url_check.sh`](./url_check.sh)** — asks for a URL, checks it with `curl`, and reports if it's unreachable (`000`) or its HTTP status code (`200`, `301`, `403`, etc.).

*(Note: Personal test domains were replaced with generic `example.com` in these public notes.)*
