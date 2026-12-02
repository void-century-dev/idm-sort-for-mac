# 🗂️ Mac File Sorter

### Automatically organize your **Downloads** and **Desktop** by file type, using Automator

> **In one sentence:** every time a new file lands in your Downloads or on your Desktop, your Mac quietly moves it into a tidy folder like `Images`, `Documents`, or `Videos`. No clicking, no dragging.

---

## 📑 Table of Contents

1. [What is this?](#-what-is-this)
2. [How it works](#-how-it-works)
3. [Where your files will end up](#-where-your-files-will-end-up)
4. [Before you start](#-before-you-start)
5. [The script](#-the-script)
6. [Setup A: Sort your Downloads folder](#-setup-a-sort-your-downloads-folder)
7. [Setup B: Sort your Desktop](#-setup-b-sort-your-desktop)
8. [Test it](#-test-it)
9. [Sort the files you already have](#-sort-the-files-you-already-have)
10. [Understanding the script, line by line](#-understanding-the-script-line-by-line)
11. [Customize it](#-customize-it)
12. [Troubleshooting](#-troubleshooting)
13. [Turn it off or remove it](#-turn-it-off-or-remove-it)
14. [FAQ](#-faq)

---

## 🤔 What is this?

This guide has two small automations for macOS:

| | Watches | Sends files to |
|---|---|---|
| **Setup A** | `~/Downloads` | Category folders inside **Downloads** |
| **Setup B** | `~/Desktop` | The **same** category folders inside **Downloads** |

They are built from three pieces that ship with every Mac:

- **Automator**: Apple's built-in app for making automations without much coding.
- **Folder Actions**: a macOS feature that runs an automation when something is added to a folder.
- **A short shell script**: the part that decides which folder each file belongs in.

> 💡 **Good news:** both setups use the **exact same script**. The only difference is which folder you tell Automator to watch.

---

## ⚙️ How it works

```
   You download a file                You save a file
   into ~/Downloads                   on your Desktop
          │                                  │
          ▼                                  ▼
 ┌──────────────────┐              ┌──────────────────┐
 │  Folder Action A │              │  Folder Action B │
 │ (watches         │              │ (watches         │
 │  Downloads)      │              │  Desktop)        │
 └────────┬─────────┘              └────────┬─────────┘
          │                                  │
          └───────────────┬──────────────────┘
                          ▼
                ┌───────────────────┐
                │   Sorting script  │
                │ looks at the file │
                │ extension (.pdf,  │
                │ .png, .mp4 ...)   │
                └─────────┬─────────┘
                          ▼
        ~/Downloads/Documents, Images, Videos, ...
```

1. A new file appears in a watched folder.
2. macOS hands that file to your Automator workflow.
3. The script reads the file's **extension** (the letters after the final dot).
4. It moves the file into the matching folder, creating the folder first if needed.

---

## 📁 Where your files will end up

| 📂 Folder | 📄 File types it catches |
|---|---|
| **Images** | jpg, jpeg, png, gif, heic, webp, svg, bmp, tiff, raw |
| **Images/Screenshots** | Screenshots (images named `Screenshot…` or `Screen Shot…`) |
| **Documents** | pdf, doc, docx, txt, rtf, pages, odt, md, epub |
| **Spreadsheets** | xls, xlsx, csv, numbers, ods |
| **Presentations** | ppt, pptx, key |
| **Videos** | mp4, mov, mkv, avi, webm, m4v |
| **Audio** | mp3, wav, aac, flac, m4a, ogg |
| **Archives** | zip, rar, 7z, tar, gz, tgz, bz2 |
| **Installers** | dmg, pkg, iso |
| **Code** | py, js, ts, html, css, json, sh, java, c, cpp, swift |
| **Other** | Anything not listed above |

> 🛡️ **Safety built in**
> - Files are **moved, never deleted**.
> - If a file with the same name already exists in the destination, your file is **left where it is** and nothing is overwritten.
> - Half-finished downloads (`.crdownload`, `.part`, `.download`, `.tmp`, `.opdownload`) are **skipped** until they complete.
> - Folders and apps sitting in Downloads or on the Desktop are **ignored**. Only loose files move.

---

## ✅ Before you start

You'll need:

- [ ] A Mac with **Automator** (it is pre-installed in `Applications`).
- [ ] About **10 minutes**.
- [ ] A text-friendly mindset: you will copy and paste one block of code. You do **not** need to understand it to use it (though [there's a line-by-line explanation](#-understanding-the-script-line-by-line) if you're curious).

> ⚠️ **Heads-up on menu names:** Apple moves things around between macOS versions. If a menu item has a slightly different name on your Mac, use the search box in **System Settings** or look nearby. The overall steps stay the same.

---

## 📜 The script

This is the heart of both setups. Keep it handy: you'll paste it in the steps below.

```zsh
DL="$HOME/Downloads"

for f in "$@"; do
  [[ -f $f ]] || continue
  name=${f:t}
  ext=${f:e:l}
  case $ext in
    crdownload|download|part|tmp|opdownload) continue ;;
    jpg|jpeg|png|gif|heic|webp|svg|bmp|tiff|raw) dest=Images ;;
    pdf|doc|docx|txt|rtf|pages|odt|md|epub) dest=Documents ;;
    xls|xlsx|csv|numbers|ods) dest=Spreadsheets ;;
    ppt|pptx|key) dest=Presentations ;;
    mp4|mov|mkv|avi|webm|m4v) dest=Videos ;;
    mp3|wav|aac|flac|m4a|ogg) dest=Audio ;;
    zip|rar|7z|tar|gz|tgz|bz2) dest=Archives ;;
    dmg|pkg|iso) dest=Installers ;;
    py|js|ts|html|css|json|sh|java|c|cpp|swift) dest=Code ;;
    *) dest=Other ;;
  esac

  # screenshots go into a nested folder
  if [[ $dest == Images && ( $name == Screenshot* || $name == "Screen Shot"* ) ]]; then
    dest=Images/Screenshots
  fi

  [[ -d $DL/$dest ]] || mkdir -p "$DL/$dest"
  mv -n -- "$f" "$DL/$dest/"
done
```

> 📋 **Tip:** use the copy button on the code block, or select everything between the lines and press `Cmd + C`. Avoid retyping it. A single wrong quote or bracket will break it.

---

## 🅰️ Setup A: Sort your Downloads folder

### Step 1: Open Automator and start a Folder Action

1. Press **`Cmd + Space`**, type **Automator**, and press **Return**.
2. In the window that appears, click **New Document** (or choose **File → New**).
3. Select **Folder Action** and click **Choose**.

### Step 2: Tell it which folder to watch

At the top of the workflow you'll see:

> **Folder Action receives** `files and folders` **added to** `[ Choose a folder ▾ ]`

1. Click the dropdown on the right.
2. Choose **Other…**
3. Pick your **Downloads** folder and click **Choose**.

### Step 3: Add the "Run Shell Script" action

1. In the left sidebar, click in the search box and type **Run Shell Script**.
2. **Double-click** the result. It appears in the workflow area on the right.
3. Set the options on that block:

| Setting | Value |
|---|---|
| **Shell** | `/bin/zsh` |
| **Pass input** | **as arguments** |

### Step 4: Paste the script

1. Click inside the big text box of the action. It contains the word `cat` by default.
2. Press **`Cmd + A`** to select everything, then **delete** it.
3. Paste [the script](#-the-script) with **`Cmd + V`**.

### Step 5: Save it

1. Press **`Cmd + S`**.
2. Name it **Sort Downloads** and click **Save**.

> Automator saves Folder Actions automatically in `~/Library/Workflows/Applications/Folder Actions/`, so you don't need to choose a location.

### Step 6: Confirm it's attached (and switched on)

1. Open **Finder** and **right-click** your Downloads folder.
2. Choose **Quick Actions → Folder Actions Setup…**. If you don't see it, look under **Services**.
3. Check that:
   - ✅ **Enable Folder Actions** is ticked.
   - ✅ **Downloads** appears in the left list.
   - ✅ **Sort Downloads.workflow** appears on the right with its box ticked.

If the workflow isn't listed, click **+** under the right-hand pane and add **Sort Downloads.workflow**.

🎉 **Setup A is done.** Jump to [Test it](#-test-it) or continue with Setup B.

---

## 🅱️ Setup B: Sort your Desktop

It's the same process with a different watched folder and name.

### Step 1: Create a new Folder Action
Open **Automator → File → New → Folder Action → Choose**.

### Step 2: Watch the Desktop
Click the dropdown next to **"added to"**, choose **Other…**, and select your **Desktop** folder.

### Step 3: Add the same script
1. Search for and double-click **Run Shell Script**.
2. Set **Shell** to `/bin/zsh` and **Pass input** to **as arguments**.
3. Replace the default `cat` with [the same script](#-the-script).

> 🔁 **You do not need to change anything in the script.** It always sends files to `~/Downloads/<category>`, whichever folder it was triggered from.

### Step 4: Save and verify
1. Press **`Cmd + S`** and name it **Sort Desktop**.
2. In Finder, right-click the **Desktop** folder → **Quick Actions → Folder Actions Setup…**
3. Confirm **Enable Folder Actions** is ticked, **Desktop** is on the left, and **Sort Desktop.workflow** is ticked on the right.

> ⚠️ **Heads-up:** with this on, a screenshot you take disappears from the Desktop within seconds and appears in `Downloads/Images/Screenshots`. That's by design, but it surprises people the first time.

> ☁️ **iCloud users:** if your Desktop is synced to iCloud, moving files into Downloads takes them out of iCloud sync, unless Downloads is synced too. Check before enabling Setup B.

---

## 🧪 Test it

1. **Download something small**, like a PDF or an image from any website. Alternatively, save any file onto your Desktop.
2. Wait **1 to 3 seconds**.
3. Open your **Downloads** folder. You should see a new category folder (for example `Documents`) with your file inside.

| What you did | What you should see |
|---|---|
| Downloaded a PDF | `Downloads/Documents/yourfile.pdf` |
| Saved a PNG photo | `Downloads/Images/yourfile.png` |
| Took a screenshot (Setup B) | `Downloads/Images/Screenshots/Screenshot ….png` |
| Downloaded an odd file type | `Downloads/Other/yourfile.xyz` |

> 👀 While it's working you may see a small **gear icon** in the menu bar. That's Automator running, and it disappears when it's done.

---

## 🧹 Sort the files you already have

Folder Actions only react to **new** files, so what's already sitting in Downloads or on the Desktop won't move on its own. Run this **once** to tidy up.

**1. Save the script to a file.** Open **Terminal** (`Cmd + Space` → *Terminal*) and run:

```bash
nano ~/sort-files.zsh
```

Paste [the script](#-the-script), then press **`Ctrl + O`**, **Return**, **`Ctrl + X`** to save and exit.

**2. Run it on your existing files:**

```bash
# Tidy up Downloads
zsh ~/sort-files.zsh ~/Downloads/*(.N)

# Tidy up the Desktop
zsh ~/sort-files.zsh ~/Desktop/*(.N)
```

> 💡 `(.N)` means "regular files only, and don't complain if there are none." It keeps folders and apps out of the way.

---

## 🔍 Understanding the script, line by line

You don't need this to use the guide, but it helps if you want to change something later.

| Line | What it does, in plain English |
|---|---|
| `DL="$HOME/Downloads"` | Remembers where your Downloads folder is, so the script knows where to put things. |
| `for f in "$@"; do` | Takes each file that Automator handed over and handles them **one at a time**. `f` is the current file. |
| `[[ -f $f ]] \|\| continue` | If the item is **not** a regular file (for example, a folder), skip it. |
| `name=${f:t}` | Grabs just the file's **name** (without the folder path). |
| `ext=${f:e:l}` | Grabs the file's **extension** in **lowercase**, so `PHOTO.JPG` and `photo.jpg` are treated the same. |
| `case $ext in … esac` | A decision table. It matches the extension against each list and sets `dest` (the destination folder name). |
| `crdownload\|download\|… ) continue` | Unfinished downloads are skipped for now. |
| `*) dest=Other` | The catch-all: anything unrecognized goes to **Other**. |
| `if [[ $dest == Images && ( … Screenshot … ) ]]` | If it's an image **and** its name starts with *Screenshot* or *Screen Shot*, change the destination to `Images/Screenshots`. |
| `[[ -d $DL/$dest ]] \|\| mkdir -p "$DL/$dest"` | If the destination folder doesn't exist yet, create it (including any parent folders). |
| `mv -n -- "$f" "$DL/$dest/"` | **Move** the file into the destination. `-n` means *never overwrite*, and `--` keeps odd filenames safe. |
| `done` | Go on to the next file. |

---

## 🎛️ Customize it

### ➕ Add a new file type
Find the line for the right category and add the extension, separated by `|`:

```zsh
pdf|doc|docx|txt|rtf|pages|odt|md|epub|pptx ) dest=Documents ;;
```

### 🆕 Create a brand-new category
Add a new line **above** the `*) dest=Other ;;` line:

```zsh
ttf|otf|woff|woff2) dest=Fonts ;;
```

### ✏️ Rename a folder
Change the word after `dest=`, for example `dest=Images` → `dest=Pictures`.

### 🚫 Keep screenshots on the Desktop
Add this as the **first line inside the loop** (right after `for f in "$@"; do`):

```zsh
[[ ${f:t} == Screenshot* ]] && continue
```

### 📍 Send files somewhere other than Downloads
Change the first line, for example:

```zsh
DL="$HOME/Documents/Sorted"
```

> 🔧 After editing, open the workflow in Automator (**File → Open**, or find it in `~/Library/Workflows/Applications/Folder Actions/`), update the script, and press **`Cmd + S`**. No other steps are needed.

---

## 🛠️ Troubleshooting

| 😕 Problem | ✅ What to try |
|---|---|
| **Nothing happens** | Open **System Settings → Privacy & Security → Files and Folders** (or **Full Disk Access**) and allow **Automator**, **System Events**, and **Finder** to access Downloads and Desktop. |
| **Still nothing** | Open **Folder Actions Setup**, untick **Enable Folder Actions**, then tick it again. |
| **Workflow missing from Folder Actions Setup** | Click **+** under the right-hand pane and add it from `~/Library/Workflows/Applications/Folder Actions/`. |
| **Some files stay where they are** | A file with the same name already exists in the destination (the script never overwrites). Rename or delete the duplicate. |
| **Old files aren't sorted** | Expected. Use [Sort the files you already have](#-sort-the-files-you-already-have). |
| **A download is stuck unsorted** | It may still be downloading. It gets handled once it finishes and the temporary file extension disappears. |
| **Script shows an error** | Check that **Shell** is `/bin/zsh` and **Pass input** is **as arguments**. Re-paste the script and make sure you copied all of it. |
| **Want to see what went wrong** | Open **Console.app** and search for `Automator` or `Folder Actions`. |

---

## 🔌 Turn it off or remove it

**Pause it temporarily**
1. Right-click the folder → **Quick Actions → Folder Actions Setup…**
2. Untick the workflow (or untick **Enable Folder Actions** to pause all of them).

**Remove it completely**
1. In **Folder Actions Setup**, select the workflow and click **−**.
2. In Finder, press **`Cmd + Shift + G`**, enter `~/Library/Workflows/Applications/Folder Actions/`, and delete the workflow file.

> ✅ Files already sorted stay exactly where they are. Removing the automation doesn't undo anything.

---

## ❓ FAQ

<details>
<summary><b>Does it slow down my Mac or drain the battery?</b></summary>

No. It does nothing until a file arrives. When one does, it runs for a moment and stops.
</details>

<details>
<summary><b>Can I use it on only one folder?</b></summary>

Yes. Build just Setup A or just Setup B. They're independent.
</details>

<details>
<summary><b>Will it break if I download many files at once?</b></summary>

No. The script loops through every file it's given and sorts each one.
</details>

<details>
<summary><b>What about files with no extension?</b></summary>

They go to **Other**.
</details>

<details>
<summary><b>Does it sort files inside folders?</b></summary>

No. It only handles loose files placed directly in the watched folder. Folders themselves are left alone.
</details>

<details>
<summary><b>Can I undo a sort?</b></summary>

There's no automatic undo, but nothing is deleted. Open the category folder in Finder and drag the files back out.
</details>

<details>
<summary><b>It's an older or newer macOS and the menus look different. Now what?</b></summary>

The concepts are identical: Automator → Folder Action → Run Shell Script → paste the script. If a menu is named differently, use the search field in **System Settings** or Finder's menu bar help search.
</details>

---

<p align="center"><b>Happy organizing! 🎉</b><br>Your Downloads folder will thank you.</p>
