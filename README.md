# 🗂️ Mac File Sorter

### Automatically organize your **Downloads** folder and your **Desktop** by file type, with no coding knowledge needed

> **What you'll end up with:** every time a new file lands in your Downloads folder or on your Desktop, your Mac quietly moves it into a tidy folder such as `Images`, `Documents`, or `Videos`. You won't have to click or drag anything.

**Time needed:** about 15 minutes for one setup, about 25 for both.
**Skill needed:** none. If you can copy and paste, you can do this.

---

## 📑 Contents

1. [How to use this guide](#-how-to-use-this-guide)
2. [Mac basics you'll need](#-mac-basics-youll-need)
3. [Glossary](#-glossary-plain-english)
4. [What you're building](#-what-youre-building)
5. [Where your files will end up](#-where-your-files-will-end-up)
6. [Step 0: Get ready](#-step-0-get-ready-5-minutes)
7. [Step 1: Copy the script](#-step-1-copy-the-script)
8. [Setup A: Sort your Downloads folder](#-setup-a-sort-your-downloads-folder)
9. [Setup B: Sort your Desktop](#-setup-b-sort-your-desktop)
10. [Step 4: Allow the permission pop-ups](#-step-4-allow-the-permission-pop-ups)
11. [Step 5: Check it's switched on](#-step-5-check-its-switched-on)
12. [Step 6: Test it](#-step-6-test-it)
13. [Sort the files you already have](#-optional-sort-the-files-you-already-have)
14. [What the script does, line by line](#-what-the-script-does-line-by-line)
15. [Customize it](#-customize-it)
16. [Troubleshooting](#-troubleshooting-find-your-step)
17. [Pause, undo, or remove](#-pause-undo-or-remove)
18. [FAQ](#-faq)
19. [Cheat sheet](#-cheat-sheet)

---

## 🧭 How to use this guide

- Follow the steps **in order**. Don't skip ahead.
- Every step ends with a **✅ Checkpoint** telling you what you should see on your screen. If you don't see it, stop and go to [Troubleshooting](#-troubleshooting-find-your-step).
- Things you **click or press** are in **bold**. Things you **type or paste** are in `code font`.
- Key combinations are written like **`Cmd + Space`**, which means: hold the **Cmd (⌘)** key, tap **Space**, then let go of both.
- **Do you need both setups?** No. **Setup A** sorts Downloads. **Setup B** sorts the Desktop. Do either or both.

> ⚠️ **Menu names can differ.** Apple moves things around between macOS versions, and I can't see your screen. If a button or menu has a slightly different name from the one in this guide, look for the closest match nearby. The overall flow stays the same.

---

## 🍎 Mac basics you'll need

A one-minute primer on things this guide takes for granted.

### Finder
**Finder** is the app that shows your files and folders. It's the smiling blue-and-white face icon at the far left of the Dock (the row of icons at the bottom of the screen). Click it to open a window.

### Spotlight (the fastest way to open anything)
Press **`Cmd + Space`**. A search bar appears in the middle of your screen. Type the name of an app, such as `Automator`, then press **Return** to open it.

### The menu bar
The strip along the very top of the screen. Its words (**File**, **Edit**, **View**, and so on) belong to whichever app is in front. Click **File** while Automator is open and you'll see Automator's File menu.

### Folders you'll meet in this guide

| Folder | How to open it quickly |
|---|---|
| **Downloads** | In Finder, press **`Option + Cmd + L`**, or click **Downloads** in the left sidebar |
| **Desktop** | In Finder, press **`Shift + Cmd + D`**, or click **Desktop** in the left sidebar |
| **Any folder by its path** | In Finder, press **`Shift + Cmd + G`**, type the path, press **Return** |

### File extensions
Every file's name ends with a dot and a few letters, such as `report.pdf` or `holiday.png`. Those last letters are the **extension**. They tell your Mac what kind of file it is, and **this guide sorts by extension**.

By default, your Mac may *hide* extensions. Let's turn them on so you can see them (this is also part of [Step 0](#-step-0-get-ready-5-minutes)).

### Terminal (only needed in one optional section)
**Terminal** is an app where you type commands instead of clicking. You'll only use it in [one optional section](#-optional-sort-the-files-you-already-have), and the instructions are fully spelled out.

---

## 📖 Glossary (plain English)

| Word | What it means here |
|---|---|
| **Automator** | A free app that comes with your Mac. It lets you build little automations by stacking "actions" together. |
| **Workflow** | One finished automation that you've built and saved in Automator. |
| **Folder Action** | A workflow attached to a folder. It runs by itself whenever something new is added to that folder. |
| **Script** | A short piece of text that tells the computer what to do, step by step. You'll paste one in. |
| **Shell** | The program that reads and runs a script. We use one called **zsh**, which every modern Mac has. |
| **Argument** | A piece of information handed to a script. Here, the arguments are the new files. |
| **Extension** | The letters after the last dot in a file name (`.pdf`, `.jpg`). |
| **Path** | The "address" of a file or folder, such as `/Users/yourname/Downloads`. |
| **`~` (tilde)** | A shortcut meaning "my home folder". `~/Downloads` means *your* Downloads folder. |
| **Quick Action / Service** | Other names Apple uses for small automations. You may see them in menus. |

---

## 🎯 What you're building

| | Watches this folder | Sends files to |
|---|---|---|
| **Setup A** | Downloads | Category folders inside **Downloads** |
| **Setup B** | Desktop | The **same** category folders inside **Downloads** |

```
  New file appears in Downloads           New file appears on Desktop
              │                                       │
              ▼                                       ▼
     ┌────────────────┐                      ┌────────────────┐
     │ Folder Action A │                      │ Folder Action B │
     └───────┬────────┘                      └───────┬────────┘
             └──────────────────┬────────────────────┘
                                ▼
                    ┌─────────────────────┐
                    │ The sorting script  │
                    │ reads the extension │
                    │ (.pdf, .png, .mp4)  │
                    └──────────┬──────────┘
                               ▼
        ~/Downloads/Documents   ~/Downloads/Images   ~/Downloads/Videos ...
```

> 💡 **Both setups use the exact same script.** The only difference is which folder you tell Automator to watch.

---

## 📁 Where your files will end up

| 📂 Folder | 📄 File types it catches |
|---|---|
| **Images** | jpg, jpeg, png, gif, heic, webp, svg, bmp, tiff, raw |
| **Images/Screenshots** | Image files whose names start with `Screenshot` or `Screen Shot` |
| **Documents** | pdf, doc, docx, txt, rtf, pages, odt, md, epub |
| **Spreadsheets** | xls, xlsx, csv, numbers, ods |
| **Presentations** | ppt, pptx, key |
| **Videos** | mp4, mov, mkv, avi, webm, m4v |
| **Audio** | mp3, wav, aac, flac, m4a, ogg |
| **Archives** | zip, rar, 7z, tar, gz, tgz, bz2 |
| **Installers** | dmg, pkg, iso |
| **Code** | py, js, ts, html, css, json, sh, java, c, cpp, swift |
| **Other** | Anything not listed above |

The category folders are **created automatically** the first time a matching file arrives. You don't need to make them yourself.

> 🛡️ **Safety built in**
> - Files are **moved, never deleted**.
> - If a file with the same name already exists in the destination, your file **stays where it is**. Nothing is overwritten.
> - Half-finished downloads (`.crdownload`, `.part`, `.download`, `.tmp`, `.opdownload`) are **skipped** until they finish.
> - **Folders and apps** in Downloads or on the Desktop are **ignored**. Only loose files move.

---

## 🧰 Step 0: Get ready (5 minutes)

### 0.1 Show file extensions

1. Click an empty spot on your desktop, or click the **Finder** icon in the Dock, so that **Finder** is the front app.
2. In the menu bar at the top, click **Finder**, then **Settings…** (on older Macs this is called **Preferences…**). You can also press **`Cmd + ,`**.
3. Click the **Advanced** tab (it may have a gear icon).
4. Tick the box **Show all filename extensions**.
5. Close the window with the red dot in its top-left corner.

✅ **Checkpoint:** open your Downloads folder (**`Option + Cmd + L`** in Finder). File names now end with things like `.pdf` or `.png`.

### 0.2 Write down your macOS version (optional but useful)

1. Click the **Apple menu ** at the far top-left of the screen.
2. Click **About This Mac**.
3. Note the macOS name or number shown.

If something later doesn't match this guide, knowing your version helps you (or anyone assisting you) work out why.

### 0.3 Know where your home folder is

Your **home folder** is named after your Mac username. In Finder, press **`Shift + Cmd + H`** to open it. Inside you'll see **Desktop**, **Documents**, **Downloads**, and so on. Everything in this guide lives in there.

✅ **Checkpoint:** you can open Downloads and Desktop using the shortcuts in the table above.

---

## 📋 Step 1: Copy the script

This is the part that does the sorting. You'll paste it into Automator in a moment, so first let's copy it correctly.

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

**How to copy it:**

1. Use the **copy button** at the top-right corner of the code box above, if your viewer shows one.
2. If there's no copy button, click once at the very start of the code, hold the mouse button down, drag to the very end, and release. Then press **`Cmd + C`**.
3. Make sure you copied **everything**, from `DL=` on the first line to `done` on the last.

> ⚠️ **Don't paste it through Notes, Pages, Word, or an email first.** Those apps can quietly turn straight quotes (`"`) into curly quotes (`"`), which breaks the script. Paste it straight into Automator in the next step.

> 📝 **Keep the copy on your clipboard.** If you copy something else before pasting, come back here and copy the script again.

✅ **Checkpoint:** the script is on your clipboard. (You can't see it, but you'll see it appear when you paste in Setup A.)

---

## 🅰️ Setup A: Sort your Downloads folder

### A1. Open Automator

1. Press **`Cmd + Space`**.
2. Type `Automator`.
3. Press **Return**.

*Other ways:* in Finder press **`Shift + Cmd + A`** to open **Applications**, then double-click **Automator**.

✅ **Checkpoint:** Automator opens, and you see a window titled **"Choose a type for your document"** with icons such as *Workflow*, *Application*, and *Folder Action*.

> If no such window appears, click **File** in the menu bar, then **New** (or press **`Cmd + N`**).

### A2. Choose "Folder Action"

1. Click the icon labelled **Folder Action** (it's a folder with a gear on it).
2. Click the **Choose** button at the bottom-right of the window.

✅ **Checkpoint:** a new blank workflow window opens. Near the top of the right-hand area you see a bar that says:
**"Folder Action receives `files and folders` added to `[Choose folder ▾]`"**

### A3. Pick the Downloads folder

1. Click the **small dropdown** at the end of that bar (it reads *Choose folder*, or shows a folder name).
2. In the list that opens, click **Other…**
3. A file-picker window opens. In its **left sidebar**, click **Downloads**.
4. Click the **Choose** button at the bottom-right.

✅ **Checkpoint:** the dropdown now reads **Downloads**.

> If **Downloads** isn't in the sidebar: press **`Shift + Cmd + G`**, type `~/Downloads`, press **Return**, then click **Choose**.

### A4. Find the "Run Shell Script" action

1. Look at the **left side** of the Automator window. At the top of the leftmost column you'll see two tabs: **Actions** and **Variables**. Make sure **Actions** is selected.
2. Click in the **search box** near the top of the window (it has a magnifying-glass icon).
3. Type `Run Shell Script`.
4. In the results below, **double-click** the item named **Run Shell Script**.

✅ **Checkpoint:** a new grey block titled **Run Shell Script** appears on the right, under the "Folder Action receives…" bar.

> **Why double-click?** Dragging it over also works, but double-clicking is easier and puts it in the right place.

### A5. Set the two dropdowns on that block

Inside the **Run Shell Script** block, you'll see a few settings near the top.

1. Find the dropdown labelled **Shell**. If it says `/bin/bash`, click it and choose **`/bin/zsh`**.
2. Find the dropdown labelled **Pass input**. It probably says **to stdin**. Click it and choose **as arguments**.

> ⚠️ **This is the step beginners most often miss.** If **Pass input** stays on *to stdin*, the script will run but nothing will move.

✅ **Checkpoint:** Shell reads **/bin/zsh** and Pass input reads **as arguments**.

### A6. Paste the script

1. Click once **inside the big white text area** of the Run Shell Script block. It already contains some text (for example `cat` or a short `for f in "$@"` loop).
2. Press **`Cmd + A`** to select **all** of that text.
3. Press **Delete** to clear it.
4. Press **`Cmd + V`** to paste the script you copied in Step 1.

✅ **Checkpoint:** the text area now begins with `DL="$HOME/Downloads"` and ends with `done`. All the lines are there and none of the original default text remains.

> If you see anything else (such as `cat`, or two copies of the script), repeat steps 2 to 4.

### A7. Save the workflow

1. Press **`Cmd + S`**.
2. In the **Save As** box that appears, type the name: `Sort Downloads`.
3. Leave the save location as it is. Automator automatically chooses the correct Folder Actions location.
4. Click **Save**.

✅ **Checkpoint:** the title bar at the top of the Automator window now says **Sort Downloads**.

> The file is saved at `~/Library/Workflows/Applications/Folder Actions/Sort Downloads.workflow`. You don't need to open it there. You can edit it later via **File → Open** in Automator.

🎉 **Setup A is built.** Go to [Setup B](#-setup-b-sort-your-desktop) if you also want the Desktop sorted, or skip to [Step 4](#-step-4-allow-the-permission-pop-ups).

---

## 🅱️ Setup B: Sort your Desktop

This is the same recipe with a different folder and name. Every step is written out in full so you can do Setup B without Setup A.

> 💬 **Reminder:** you need the script on your clipboard. If unsure, go back to [Step 1](#-step-1-copy-the-script) and copy it again.

### B1. Open Automator
1. Press **`Cmd + Space`**, type `Automator`, press **Return**.

*If Automator is already open with Setup A finished:* click **File → New** (**`Cmd + N`**).

✅ **Checkpoint:** you see the **"Choose a type for your document"** window.

### B2. Choose "Folder Action"
1. Click **Folder Action**.
2. Click **Choose**.

✅ **Checkpoint:** a blank workflow with the bar **"Folder Action receives files and folders added to…"**

### B3. Pick the Desktop folder
1. Click the **dropdown** at the end of the bar.
2. Click **Other…**
3. In the file-picker's **left sidebar**, click **Desktop**.
4. Click **Choose**.

✅ **Checkpoint:** the dropdown reads **Desktop**.

> ⚠️ Make sure it says **Desktop**, not **Downloads**. Watching the wrong folder is the most common mistake in Setup B.

### B4. Add "Run Shell Script"
1. In the left column, make sure the **Actions** tab is selected.
2. Click the **search box** and type `Run Shell Script`.
3. **Double-click** **Run Shell Script** in the results.

✅ **Checkpoint:** the grey **Run Shell Script** block appears in the workflow.

### B5. Set the dropdowns
1. **Shell** → choose **`/bin/zsh`**.
2. **Pass input** → choose **as arguments**.

✅ **Checkpoint:** Shell shows **/bin/zsh** and Pass input shows **as arguments**.

### B6. Paste the script
1. Click inside the big white text area.
2. Press **`Cmd + A`**, then **Delete**.
3. Press **`Cmd + V`**.

✅ **Checkpoint:** the text starts with `DL="$HOME/Downloads"` and ends with `done`.

> 🔁 **Do not change anything in the script.** It always sends files to your *Downloads* category folders, no matter which folder triggered it. That's why `Downloads` still appears at the top, even though this workflow watches the Desktop.

### B7. Save it
1. Press **`Cmd + S`**.
2. Name it `Sort Desktop`.
3. Click **Save**.

✅ **Checkpoint:** the title bar reads **Sort Desktop**.

> 📸 **Good to know:** macOS saves screenshots to the Desktop by default. With Setup B on, each screenshot will vanish from the Desktop within seconds and appear in `Downloads/Images/Screenshots`. If you'd rather keep screenshots on the Desktop, see [Customize it](#-customize-it).

> ☁️ **iCloud users:** if your Desktop is synced to iCloud ("Desktop & Documents Folders" is on), moving files into Downloads takes them out of iCloud sync, unless Downloads is synced too. Decide whether that suits you before using Setup B.

---

## 🔐 Step 4: Allow the permission pop-ups

macOS protects your files. The first time your workflow touches Downloads or the Desktop, you may see a pop-up like:

> **"Automator" would like to access files in your Downloads folder.**

(or "…Desktop folder", or a similar message mentioning **System Events** or **Finder**).

**What to do:** click **Allow** (or **OK**) every time. You'll normally see each pop-up once.

If no pop-up appears, that's fine. Some Macs have already granted access.

### If you clicked "Don't Allow" by mistake

1. Click the **Apple menu ** → **System Settings**.
2. In the left sidebar, click **Privacy & Security**.
3. Scroll the right side until you find **Files & Folders** and click it.
4. Find **Automator** in the list. Click the small arrow beside it, then switch on **Downloads Folder** and/or **Desktop Folder**.
5. If macOS asks for your **password or Touch ID**, enter it.
6. **Quit Automator** (**`Cmd + Q`**) and open it again if asked.

### If it still won't move files (use Full Disk Access)

1. **System Settings → Privacy & Security → Full Disk Access**.
2. Click the **lock** or unlock with your **password / Touch ID** if prompted.
3. Switch on **Automator**. If it's not in the list, click **+**, press **`Shift + Cmd + A`** in the picker to jump to Applications, choose **Automator**, and click **Open**.
4. Repeat for **System Events** if it's listed. If it isn't, press **`Shift + Cmd + G`** in the picker, type `/System/Library/CoreServices/`, find **System Events**, and add it.
5. **Restart your Mac** once, to make sure the settings take effect.

> 🔒 **Full Disk Access is a broad permission.** Only grant it if the simpler Files & Folders route didn't work, and only to the apps named above.

✅ **Checkpoint:** you've answered any pop-ups, or there were none.

---

## 🔌 Step 5: Check it's switched on

Folder Actions can be switched off globally. Let's make sure yours is attached and enabled. This is the step that actually "connects" each workflow to its folder.

### 5.1 Open "Folder Actions Setup"

Try these in order until one works:

1. **Right-click route:** in Finder, right-click the **Downloads** folder (in the sidebar, or inside your home folder), then choose **Quick Actions → Folder Actions Setup…**. If you don't see **Quick Actions**, look for **Services** instead.
2. **Spotlight route:** press **`Cmd + Space`**, type `Folder Actions Setup`, and press **Return**.
3. **Folder route** (works even if the others don't):
   1. In Finder, press **`Shift + Cmd + G`**.
   2. Paste: `/System/Library/CoreServices/Applications/`
   3. Press **Return**.
   4. Double-click **Folder Actions Setup**.

✅ **Checkpoint:** a window titled **Folder Actions Setup** opens, with two lists side by side: **Folders with Actions** (left) and **Scripts** (right), and a checkbox at the top-left labelled **Enable Folder Actions**.

### 5.2 Switch things on

1. Make sure **Enable Folder Actions** (top-left) is **ticked**.
2. In the left list, look for **Downloads** (Setup A) and/or **Desktop** (Setup B).
3. Click a folder name in the left list. On the right, check that the matching workflow is listed and its box is **ticked**:
   - **Downloads** → **Sort Downloads.workflow**
   - **Desktop** → **Sort Desktop.workflow**

### 5.3 If a folder or workflow is missing

1. To add a **folder**: click the **+** below the left list, choose the folder (**Downloads** or **Desktop**) in the picker, and click **Open**.
2. To attach a **workflow**: select that folder in the left list, click the **+** below the right list, choose the workflow (for example **Sort Downloads.workflow**), and click **Attach**.
3. Tick the box beside it.

✅ **Checkpoint:** each folder you set up appears on the left, its workflow appears on the right, and every checkbox is ticked.

---

## 🧪 Step 6: Test it

### Test for Setup A (Downloads)

Pick whichever method is easiest:

**Method 1: download a real file (no Terminal)**
1. Open **Safari**.
2. Go to any website with an image.
3. **Right-click** the image and choose **Save Image As…** (or **Download Linked File**).
4. Choose **Downloads** as the location and save.

**Method 2: create a test file (fast)**
1. Press **`Cmd + Space`**, type `Terminal`, press **Return**.
2. Type exactly the line below and press **Return**:

   ```bash
   echo "hello" > ~/Downloads/sort-test.txt
   ```
3. Nothing is printed. That's normal.

Wait **2 to 5 seconds**, then open Downloads (**`Option + Cmd + L`** in Finder).

✅ **Checkpoint:** a **Documents** folder has appeared, and `sort-test.txt` is inside it. (A saved image would land in **Images**.)

### Test for Setup B (Desktop)

1. Press **`Cmd + Space`**, type `Terminal`, press **Return**.
2. Type exactly the line below and press **Return**:

   ```bash
   echo "hello" > ~/Desktop/desk-test.txt
   ```

Wait **2 to 5 seconds**. The file should vanish from your Desktop.

✅ **Checkpoint:** open Downloads → **Documents**. `desk-test.txt` is there.

### What you might see while it works
A tiny **gear icon** may appear briefly in the menu bar at the top of the screen. That's Automator running. It disappears when done.

| What you did | Where the file should end up |
|---|---|
| Saved a PDF | `Downloads/Documents/` |
| Saved a PNG or JPG | `Downloads/Images/` |
| Took a screenshot (Setup B) | `Downloads/Images/Screenshots/` |
| Saved an `.mp4` | `Downloads/Videos/` |
| Saved a strange file type | `Downloads/Other/` |

🎉 **If your checkpoint passed, you're finished.** Clean up the test files whenever you like.

---

## 🧹 Optional: Sort the files you already have

Folder Actions only react to **new** files. Whatever is already sitting in Downloads or on the Desktop won't move by itself. Run this **once** to tidy up.

### What is Terminal?
An app where you type commands. Nothing here can harm your Mac, and nothing is deleted.

### Part 1: Save the script into a file

1. Press **`Cmd + Space`**, type `Terminal`, press **Return**. A window with a blinking cursor opens.
2. Type this and press **Return**:

   ```bash
   nano ~/sort-files.zsh
   ```
3. The screen changes to a simple text editor (called **nano**) with an empty page. That's expected.
4. Press **`Cmd + V`** to paste the script from [Step 1](#-step-1-copy-the-script). (Copy it again first if needed.)
5. To save and leave, press **`Ctrl + O`** (the **Control** key, not Cmd), then **Return** to confirm the file name, then **`Ctrl + X`** to exit.

✅ **Checkpoint:** you're back at the normal Terminal prompt. If you type `ls ~/sort-files.zsh` and press **Return**, it prints the file path (rather than "No such file").

### Part 2: Run it on your existing files

For **Downloads**, type this and press **Return**:

```bash
zsh ~/sort-files.zsh ~/Downloads/*(.N)
```

For the **Desktop**, type this and press **Return**:

```bash
zsh ~/sort-files.zsh ~/Desktop/*(.N)
```

**What to expect:** usually no output at all. When the prompt returns, it's done. Open Downloads and check the new folders.

> 💡 `(.N)` means "regular files only, and don't complain if there are none". It only works in **zsh**, which is the default Terminal shell on every modern Mac. If you see `no matches found` or a similar error, the folder had no loose files, and that's fine.

---

## 🔍 What the script does, line by line

You don't need this to use the guide. It's here so you can change things later with confidence.

| Line | Plain-English meaning |
|---|---|
| `DL="$HOME/Downloads"` | Remembers where your Downloads folder is, because that's where sorted files go. |
| `for f in "$@"; do` | Takes each file Automator hands over and deals with them **one at a time**. `f` is the current file. |
| `[[ -f $f ]] \|\| continue` | If the item **isn't a regular file** (for instance a folder), skip it. |
| `name=${f:t}` | Gets just the file's **name**, without the folder path. |
| `ext=${f:e:l}` | Gets the **extension in lowercase**, so `PHOTO.JPG` and `photo.jpg` are treated the same. |
| `case $ext in … esac` | A decision table. It compares the extension against each list and sets `dest`, the destination folder name. |
| `crdownload\|download\|… ) continue` | Unfinished downloads are skipped for now. |
| `*) dest=Other` | The catch-all. Anything unrecognized goes to **Other**. |
| `if [[ $dest == Images && ( … ) ]]` | If it's an image **and** its name starts with `Screenshot` or `Screen Shot`, the destination becomes `Images/Screenshots`. |
| `[[ -d $DL/$dest ]] \|\| mkdir -p …` | If the destination folder doesn't exist yet, create it (including nested folders). |
| `mv -n -- "$f" "$DL/$dest/"` | **Moves** the file into place. `-n` means *never overwrite*, and `--` keeps unusual file names safe. |
| `done` | Go on to the next file. |

---

## 🎛️ Customize it

To edit a saved workflow: open **Automator**, choose **File → Open…** (**`Cmd + O`**), press **`Shift + Cmd + G`**, paste `~/Library/Workflows/Applications/Folder Actions/`, press **Return**, pick the workflow, click **Open**, edit the script, then press **`Cmd + S`**. The change takes effect immediately.

### ➕ Add a new file type to an existing category
Find the category's line and add the extension, separated by `|`:

```zsh
pdf|doc|docx|txt|rtf|pages|odt|md|epub|pptx) dest=Documents ;;
```

### 🆕 Create a brand-new category
Add a new line **above** the line starting with `*) dest=Other`:

```zsh
ttf|otf|woff|woff2) dest=Fonts ;;
```

### ✏️ Rename a folder
Change the word after `dest=`. For example, `dest=Images` becomes `dest=Pictures`. (Change the screenshot line too if you rename Images.)

### 🚫 Keep screenshots on the Desktop
Add this as the **first line inside the loop**, right after the line `for f in "$@"; do`:

```zsh
  [[ ${f:t} == Screenshot* ]] && continue
```

### 📍 Send files somewhere other than Downloads
Change the first line. For example:

```zsh
DL="$HOME/Documents/Sorted"
```

---

## 🛠️ Troubleshooting: find your step

Find the step where things went wrong, then try the fixes in order.

### Automator problems (Steps A1 to A7 / B1 to B7)

| Symptom | Try this |
|---|---|
| I can't find Automator | Press **`Shift + Cmd + A`** in Finder to open Applications and look for **Automator**. |
| No "Choose a type" window | **File → New** (**`Cmd + N`**). |
| No "Folder Action" icon | Scroll the type list. It's labelled **Folder Action** and may sit below the first row. |
| The dropdown doesn't show Downloads or Desktop | Choose **Other…**, then click the folder in the picker's left sidebar. If it's absent there, press **`Shift + Cmd + G`** and type `~/Downloads` or `~/Desktop`. |
| I don't see "Run Shell Script" | Make sure the **Actions** tab (not **Variables**) is selected, then retype the name in the search box. |
| I can't find the Shell / Pass input dropdowns | They're at the top of the grey Run Shell Script block. If the block is collapsed, click its small arrow to expand it. |
| After saving, the script looks different | Reopen the workflow and check the text area still holds the full script. |

### Script problems

| Symptom | Try this |
|---|---|
| Script shows an error or red text | Re-copy the script and paste again. Check it starts with `DL=` and ends with `done`, and that you didn't paste it through Notes, Pages, or Word. |
| It runs but nothing moves | Check **Pass input** is **as arguments**, and **Shell** is **/bin/zsh**. |
| A file with an unusual name didn't move | Check whether a file with the same name already exists in the destination. The script never overwrites. |

### Folder Actions problems (Step 5)

| Symptom | Try this |
|---|---|
| I can't find Folder Actions Setup | Use the three routes in [5.1](#51-open-folder-actions-setup). The folder route always works. |
| The workflow isn't listed | Add it with **+** below the right list ([5.3](#53-if-a-folder-or-workflow-is-missing)). |
| Everything is ticked but nothing happens | Untick **Enable Folder Actions**, wait a moment, tick it again. |

### Permission problems (Step 4)

| Symptom | Try this |
|---|---|
| I clicked "Don't Allow" | Follow [If you clicked "Don't Allow"](#if-you-clicked-dont-allow-by-mistake). |
| Still blocked | Use [Full Disk Access](#if-it-still-wont-move-files-use-full-disk-access), then restart your Mac. |

### Test problems (Step 6)

| Symptom | Try this |
|---|---|
| The test file didn't move | Wait up to 10 seconds. Then re-check Steps 4 and 5. |
| The test file moved to **Other** | The extension isn't in the list. See [Customize it](#-customize-it). |
| Old files didn't move | Expected. Use [Sort the files you already have](#-optional-sort-the-files-you-already-have). |
| A download is stuck | It may still be downloading. It moves after it finishes. |
| Screenshots vanished from my Desktop | That's Setup B working. See [Customize it](#-customize-it) to exempt them. |

### Still stuck? Look at the logs

1. Press **`Cmd + Space`**, type `Console`, press **Return**.
2. In the search box at the top-right, type `Automator` or `Folder Actions`.
3. Look for error messages from around the time you ran your test. Copy them if you need to ask someone for help.

> 🖥️ **If your screens look nothing like this guide,** note your macOS version ([Step 0.2](#02-write-down-your-macos-version-optional-but-useful)) and the exact wording of the menu or button that differs. Menu names change between macOS versions, and that detail is the quickest way to find the right equivalent.

---

## ⏸️ Pause, undo, or remove

### Pause temporarily
1. Open **Folder Actions Setup** ([5.1](#51-open-folder-actions-setup)).
2. Untick the workflow, or untick **Enable Folder Actions** at the top-left to pause all folder actions.

### Remove completely
1. In **Folder Actions Setup**, select the workflow and click the **−** below the right list.
2. In Finder, press **`Shift + Cmd + G`**, paste `~/Library/Workflows/Applications/Folder Actions/`, press **Return**.
3. Drag **Sort Downloads.workflow** and/or **Sort Desktop.workflow** to the Trash.

### Undo a sort
There's no automatic undo, but **nothing is ever deleted**. Open the category folder in Finder and drag files back out to wherever you like.

> ✅ Removing the automation never changes files that were already sorted. They stay put.

---

## ❓ FAQ

<details>
<summary><b>Will this slow down my Mac or drain the battery?</b></summary>

No. It does nothing until a file arrives. Then it runs for a moment and stops.
</details>

<details>
<summary><b>Do I need both setups?</b></summary>

No. Build only Setup A or only Setup B. They're independent.
</details>

<details>
<summary><b>What if I download lots of files at once?</b></summary>

The script goes through every file it's given and sorts each one.
</details>

<details>
<summary><b>What about files with no extension?</b></summary>

They go to **Other**.
</details>

<details>
<summary><b>Does it dig into folders?</b></summary>

No. It only handles loose files placed directly in the watched folder. Folders are left alone.
</details>

<details>
<summary><b>Do I have to keep Automator open?</b></summary>

No. After saving, you can quit Automator. Folder Actions keep running in the background.
</details>

<details>
<summary><b>Does it still work after I restart?</b></summary>

Yes. Folder Actions are part of macOS and start automatically.
</details>

<details>
<summary><b>Will it move files I've just copied in from a USB drive?</b></summary>

Yes. Any new file that appears in a watched folder is treated the same way.
</details>

<details>
<summary><b>Is it safe?</b></summary>

The script only moves files within your own folders. It doesn't delete anything, doesn't overwrite anything, and doesn't use the internet.
</details>

---

## ⌨️ Cheat sheet

| I want to… | Press / do |
|---|---|
| Open Spotlight | **`Cmd + Space`** |
| Open Downloads in Finder | **`Option + Cmd + L`** |
| Open Desktop in Finder | **`Shift + Cmd + D`** |
| Open Applications | **`Shift + Cmd + A`** |
| Open my home folder | **`Shift + Cmd + H`** |
| Jump to any folder by path | **`Shift + Cmd + G`** |
| Open Finder settings | **`Cmd + ,`** (with Finder in front) |
| New Automator document | **`Cmd + N`** |
| Save | **`Cmd + S`** |
| Select all / Copy / Paste | **`Cmd + A`** / **`Cmd + C`** / **`Cmd + V`** |
| Open Folder Actions Setup | Spotlight → `Folder Actions Setup` |
| Where workflows are stored | `~/Library/Workflows/Applications/Folder Actions/` |
| Where Folder Actions Setup lives | `/System/Library/CoreServices/Applications/` |

---

<p align="center"><b>Done? Enjoy a tidy Mac. 🎉</b></p>