# Cheatsheet

Open: `F1` or `Space ch`. Search: `/word`, then `n` / `N`. Close: `q`.
Jump to a section: `/## ` then `n`. `Space` = leader, `\` = localleader (LaTeX).
Edit this file: `~/.config/nvim/cheatsheet.md`

## Modes

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `i` / `a`        | insert before / after cursor                     |
| `I` / `A`        | insert at start / end of line                    |
| `o` / `O`        | new line below / above, insert                   |
| `v` / `V`        | visual: characters / whole lines                 |
| `Ctrl-v`         | visual block (columns)                           |
| `R`              | replace mode (overwrite)                         |
| `:`              | command line                                     |
| `Esc`            | back to normal (also clears search highlight)    |
| `gv`             | reselect last visual selection                   |
| `o` (in visual)  | jump to other end of the selection               |

## Moving: characters, words, lines

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `h j k l`        | left down up right (j/k follow wrapped lines)    |
| `w` / `b` / `e`  | next word / back a word / end of word            |
| `W` / `B` / `E`  | same, WORD = anything between spaces             |
| `0` / `^` / `$`  | line start / first character / line end          |
| `f x` / `F x`    | jump to next / prev `x` on this line             |
| `t x` / `T x`    | jump to just before / after `x`                  |
| `;` / `,`        | repeat last f/t forward / backward               |
| `%`              | jump to matching bracket                         |
| `5j` / `12k`     | move 5 down / 12 up (see relative numbers)       |

## Moving: screen and file

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `gg` / `G`       | top / bottom of file                             |
| `42G` or `:42`   | go to line 42                                    |
| `Ctrl-d` / `Ctrl-u` | half page down / up (cursor stays centred)    |
| `Ctrl-f` / `Ctrl-b` | full page down / up                           |
| `zz` / `zt` / `zb`  | scroll so cursor is centre / top / bottom     |
| `{` / `}`        | prev / next blank line (paragraph)               |
| `Ctrl-o` / `Ctrl-i` | jump back / forward (after searches, gd, ]f)  |
| `gi`             | go back to last insert position, insert          |
| `` `. ``         | go to last change                                |

## Search and replace

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `/text` / `?text`| search forward / backward                        |
| `n` / `N`        | next / prev match (stays centred)                |
| `*` / `#`        | search word under cursor forward / backward      |
| `:s/a/b/g`       | replace a with b on this line                    |
| `:%s/a/b/g`      | replace in whole file (`gc` = ask each time)     |
| `Space rw`       | replace word under cursor everywhere (live preview) |
| `:g/pat/d`       | delete every line matching pat                   |

## Editing

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `x`              | delete character                                 |
| `r x`            | replace character with x                         |
| `dd` / `D`       | delete line / to end of line                     |
| `cc` / `C`       | change line / to end of line                     |
| `yy` / `Y`       | yank (copy) line / to end of line                |
| `p` / `P`        | paste after / before                             |
| `u` / `Ctrl-r`   | undo / redo                                      |
| `.`              | repeat last change                               |
| `J`              | join next line (cursor stays)                    |
| `>>` / `<<`      | indent / unindent line                           |
| `==` / `=ap`     | reindent line / paragraph                        |
| `~`              | toggle case                                      |
| `gu` / `gU`      | lowercase / uppercase + motion (`gUiw`)          |
| `Ctrl-a` / `Ctrl-x` | increment / decrement number                  |
| `gcc` / `gc`     | toggle comment line / selection (`gcap` paragraph) |
| `Ctrl-s`         | save                                             |
| `Alt-j` / `Alt-k`| move line down / up (normal + insert)            |
| `J` / `K` (visual)| move selection down / up                        |
| `<` / `>` (visual)| indent, keeps selection                         |

## Operators + motions (the vim grammar)

Action + (count) + where/what. Examples:

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `d` `c` `y` `v`  | delete / change / yank / select                  |
| `gU` `gu` `>` `<` `=` | uppercase / lowercase / indent / unindent / reindent |
| `dw`             | delete to next word                              |
| `d3w`            | delete 3 words                                   |
| `c$`             | change to end of line                            |
| `dt)`            | delete up to `)`                                 |
| `yG`             | yank to end of file                              |
| `dap`            | delete paragraph                                 |

## Text objects (after d / c / y / v / s)

`i` = inside, `a` = around (includes brackets / spaces).

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `iw` / `aw`      | word                                             |
| `iW` / `aW`      | WORD                                             |
| `is` / `as`      | sentence                                         |
| `ip` / `ap`      | paragraph                                        |
| `i"` `i'` `` i` `` | inside quotes (`a"` includes quotes)           |
| `i(` `i[` `i{` `i<` | inside brackets (`i)` `ib` same as `i(`)      |
| `it` / `at`      | inside / around HTML tag                         |
| `if` / `af`      | function body / whole function       (code)     |
| `ic` / `ac`      | class                                (code)     |
| `ia` / `aa`      | argument (aa includes the comma)     (code)     |
| `il` / `al`      | loop                                 (code)     |
| `ii` / `ai`      | if / else block                      (code)     |
| `ih`             | git hunk (changed lines)                         |
| `]f` / `[f`      | next / prev function start                       |
| `]F` / `[F`      | next / prev function end                         |

Examples: `ciw` retype word, `ci"` retype string, `di(` clear arguments,
`daf` delete function, `cif` rewrite body, `daa` delete argument, `yap` copy paragraph.

## Surround

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `s` + object + char | add: `siw"` hello -> "hello"                  |
| `si)"`           | ( hi ) -> (" hi ")                               |
| `ss"`            | surround whole line                              |
| `s"` (visual)    | surround selection                               |
| `siw)` / `siw(`  | (hello) / ( hello )                              |
| `siwt`           | surround with an HTML tag (asks for name)        |
| `ds"`            | delete surrounding quotes                        |
| `cs"'`           | change " to '                                    |
| `cs)]`           | change ( ) to [ ]                                |

## Clipboard and registers

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `y`              | yank -> also system clipboard                    |
| `d` / `c` / `x`  | stay inside nvim (don't touch system clipboard)  |
| `Space X`        | cut to system clipboard                          |
| `Space p`        | paste over selection, keep what you copied       |
| `Space d`        | delete without saving it anywhere                |
| `"ay`            | yank into register a, `"ap` paste it             |
| `"0p`            | paste last yank (not last delete)                |
| `:reg`           | list registers                                   |
| `Ctrl-r "` (insert) | paste in insert mode                          |

## Marks and macros

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `ma`             | set mark a (`mA` = across files)                 |
| `` `a `` / `'a`  | jump to mark a / its line                        |
| `qa` ... `q`     | record macro into a                              |
| `@a` / `@@`      | play macro a / replay last                       |
| `10@a`           | play macro 10 times                              |
| `:norm @a`       | (visual) run macro on every selected line        |

## Visual block

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `Ctrl-v` + `j`   | select a column                                  |
| `I` text `Esc`   | insert text on every line                        |
| `A` text `Esc`   | append text on every line (`$A` for line ends)   |
| `c` / `d`        | change / delete the block                        |

## Tabs (open files)

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `Alt-t`          | open file (no match + Enter = create it)         |
| `Alt-q` / `Alt-e`| prev / next tab                                  |
| `Alt-1` .. `Alt-9` | go to tab N, `Alt-0` last tab                  |
| `Alt-Tab` / `Ctrl-^` | back to the file you were just in            |
| `Alt-w` / `Space bd` | close tab                                    |
| `Alt-W`          | close all tabs                                   |
| `Space bo`       | close all other tabs                             |
| `Space bp` / `Space bP` | pin tab / close unpinned tabs             |
| mouse            | click tab, click x or middle-click to close      |

## Find (Telescope)

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `Space sf`       | find files                                       |
| `Space sg`       | grep text in project                             |
| `Space sw`       | grep word under cursor / selection               |
| `Space sb`       | open files (buffers)                             |
| `Space s.`       | recent files                                     |
| `Space /`        | fuzzy find in this file                          |
| `Space s/`       | grep only open files                             |
| `Space sh`       | vim help pages                                   |
| `Space sk`       | search all keymaps                               |
| `Space sd`       | diagnostics (errors)                             |
| `Space sc`       | commands                                         |
| `Space sr`       | reopen last search                               |
| `Space sn`       | nvim config files                                |
| `Space st`       | all TODO / FIXME comments                        |

Inside Telescope: `Ctrl-n`/`Ctrl-p` or arrows move, `Enter` open,
`Ctrl-v` open in vsplit, `Ctrl-x` split, `Ctrl-q` send all to quickfix,
`Ctrl-u`/`Ctrl-d` scroll preview, `Ctrl-c` or `Esc Esc` close.

## File tree (nvim-tree)

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `Space pv`       | focus tree (opens it)                            |
| `Ctrl-n`         | toggle tree                                      |
| `Enter` / `o`    | open file / folder                               |
| `a`              | new file (end with `/` for a folder)             |
| `r` / `d`        | rename / delete                                  |
| `x` / `c` / `p`  | cut / copy / paste                               |
| `y` / `Y` / `gy` | copy name / relative path / absolute path        |
| `Ctrl-v` / `Ctrl-x` | open in vsplit / split                        |
| `-` / `Ctrl-]`   | go up a folder / make folder the root            |
| `H` / `I`        | toggle dotfiles / gitignored files               |
| `W` / `E`        | collapse all / expand all                        |
| `f`              | filter by name                                   |
| `R`              | refresh                                          |
| `q`              | close tree                                       |
| `g?`             | all tree keys                                    |

## Windows (splits)

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `Space -` / `Space \|` | split below / right                        |
| `Ctrl-h/j/k/l`   | move between splits                              |
| `Ctrl-arrows`    | resize split                                     |
| `Ctrl-w =`       | make splits equal                                |
| `Ctrl-w o`       | close all other splits                           |
| `Ctrl-w c` / `:q`| close split                                      |
| `Ctrl-w x`       | swap splits                                      |

## Code (LSP)

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `gd` / `grd`     | go to definition                                 |
| `grr`            | references                                       |
| `gri`            | implementation                                   |
| `grt`            | type definition                                  |
| `grD`            | declaration                                      |
| `K`              | hover docs                                       |
| `grn`            | rename everywhere                                |
| `gra`            | code action (quick fix)                          |
| `gO` / `gW`      | symbols in file / workspace                      |
| `Ctrl-s` (insert)| signature help                                   |
| `gl`             | show error on this line                          |
| `]d` / `[d`      | next / prev diagnostic                           |
| `Space q`        | diagnostics -> location list                     |
| `Space th`       | toggle inlay hints                               |
| `Space mp`       | format file                                      |

Completion (insert): `Ctrl-k` / `Ctrl-j` next / prev, `Ctrl-y` accept,
`Ctrl-Space` open menu, `Ctrl-e` close menu.
Snippets: pick one from the menu (marked `snip`), then `Tab` / `Shift-Tab`
jump between its fields. e.g. type `for` in C++/Python, `begin` in LaTeX.

Languages: Lua, C/C++ (clangd), LaTeX (texlab), Python (basedpyright + ruff),
bash (bashls + shellcheck, needs npm). Format on save: clang-format, stylua,
ruff, shfmt. Indentation is auto-detected per file (vim-sleuth).

## Git

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `Space gg`       | lazygit                                          |
| `Space gs`       | git status (fugitive)                            |
| `]c` / `[c`      | next / prev changed hunk                         |
| `Space hs` / `Space hr` | stage / reset hunk (or selection)         |
| `Space hS` / `Space hR` | stage / reset whole file                  |
| `Space hp`       | preview hunk                                     |
| `Space hb`       | blame line                                       |
| `Space hd`       | diff this file                                   |
| `Space tb`       | toggle inline blame                              |

## Notes (Obsidian, vault ~/obsafe)

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `Space oq`       | find note by name                                |
| `Space os`       | search note contents                             |
| `Space og`       | find by tag                                      |
| `Space on`       | new note                                         |
| `Space ot` / `Space oy` | today / yesterday daily note              |
| `Space od`       | list daily notes                                 |
| `Space ob` / `Space ol` | backlinks / links in note                 |
| `Space oc`       | table of contents                                |
| `Space or`       | rename note (updates links)                      |
| `Space op`       | paste image                                      |
| `Space ox`       | toggle checkbox                                  |
| `Space oo`       | open in Obsidian app                             |
| `Space ok` (visual) | link selection to a note                      |
| `Space oe` (visual) | extract selection to new note                 |
| `gf`             | follow link                                      |
| `Space om`       | toggle rendered / raw markdown                   |

## LaTeX (vimtex, `\` = localleader)

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `\ll`            | start / stop continuous compile                  |
| `\lv`            | show position in zathura                         |
| `\lk`            | stop compiling                                   |
| `\lc`            | clean aux files                                  |
| `\le`            | show errors                                      |
| `\lt`            | table of contents                                |
| `ie` / `ae`      | inside / around environment                      |
| `i$` / `a$`      | inside / around math                             |
| `id` / `ad`      | inside / around delimiter                        |
| `dse` / `cse`    | delete / change environment                      |
| `ds$` / `cs$`    | delete / change math                             |
| `tse`            | toggle `*` on environment                        |
| `ts$`            | toggle inline / display math                     |
| Ctrl-click in zathura | jump to that line in nvim                   |

## Folds

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `za`             | toggle fold                                      |
| `zc` / `zo`      | close / open fold                                |
| `zM` / `zR`      | close all / open all                             |

## Tools and toggles

| Key              | Does                                             |
|------------------|--------------------------------------------------|
| `F1` / `Space ch`| this cheatsheet                                  |
| `Space` (wait)   | which-key menu of leader keys                    |
| `Space ?`        | keys for this buffer                             |
| `Space u`        | undo tree                                        |
| `Space z`        | zen mode                                         |
| `Space rs`       | restore session for this folder                  |
| `Alt-Space t`    | floating terminal (`Esc` = normal mode in it)    |
| `Space tw`       | toggle wrap                                      |
| `Space ts`       | toggle spell (`]s` next error, `z=` suggestions) |
| `Space cx`       | chmod +x this file                               |
| `Space mr`       | make it rain                                     |
| `]t` / `[t`      | next / prev TODO / FIXME comment                 |

## Command line

| Command          | Does                                             |
|------------------|--------------------------------------------------|
| `:w` / `:q` / `:wq` | save / quit / both                            |
| `:SudaWrite`     | save a root-owned file (asks sudo password); opening one switches to sudo mode automatically |
| `:q!` / `:qa`    | quit discarding changes / quit all               |
| `:e file`        | open file                                        |
| `:e!`            | reload file, drop changes                        |
| `:sort`          | sort lines (visual)                              |
| `:!cmd`          | run shell command                                |
| `:r !cmd`        | insert command output                            |
| `:noh`           | clear highlight                                  |
| `:Lazy`          | plugins                                          |
| `:Mason`         | language servers                                 |
| `:checkhealth`   | diagnose problems                                |
| `Ctrl-r Ctrl-w`  | (in :) insert word under cursor                  |
| `q:`             | command history window                           |
