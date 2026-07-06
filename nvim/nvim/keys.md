# Neovim Navigation and Commenting Shortcuts

## 1. Basic Cursor Navigation

| Key         | Action                    |
| ----------- | ------------------------- |
| `h`         | move left                 |
| `j`         | move down                 |
| `k`         | move up                   |
| `l`         | move right                |
| `0`         | start of line             |
| `^`         | first non blank character |
| `$`         | end of line               |
| `gg`        | go to top of file         |
| `G`         | go to bottom of file      |
| `{number}G` | go to line number         |
| `:{number}` | go to line number         |

Example:
:50

Go to line 50.

---

# 2. Word Navigation

| Key | Action          |
| --- | --------------- |
| `w` | next word start |
| `W` | next WORD start |
| `e` | end of word     |
| `E` | end of WORD     |
| `b` | previous word   |
| `B` | previous WORD   |

---

# 3. Scrolling

| Key        | Action              |
| ---------- | ------------------- |
| `Ctrl + d` | half page down      |
| `Ctrl + u` | half page up        |
| `Ctrl + f` | full page down      |
| `Ctrl + b` | full page up        |
| `zz`       | center current line |
| `zt`       | line to top         |
| `zb`       | line to bottom      |

---

# 4. Searching

| Key     | Action          |
| ------- | --------------- |
| `/text` | search forward  |
| `?text` | search backward |
| `n`     | next result     |
| `N`     | previous result |

Example:
/function

---

# 5. Matching Brackets

| Key | Action                         |
| --- | ------------------------------ |
| `%` | jump between matching brackets |

Works with:
()
{}
[]
