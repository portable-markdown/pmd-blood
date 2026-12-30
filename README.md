# pmd-blood

[Portable Markdown](https://github.com/portable-markdown/spec) (PMD) in [Blood](https://blood-lang.org): a parser and checker, the layout rules, export to PDF and SVG, and a compiler from Markdown.

It is a port of [`pmd-rs`](https://github.com/portable-markdown/pmd-rs), the reference implementation in Rust, at commit [`1241d7d`](https://github.com/portable-markdown/pmd-rs/commit/1241d7d), and gives what that gives: the same verdicts and messages, the same layout sections, and the same PDF and SVG files, byte for byte. [Beside the reference](#beside-the-reference) says how that is checked, and where the two differ.

## Packages

| Package | What it does |
|:--|:--|
| `pmd` | Reads a PMD file, checks that it is valid, and reads and writes the layout section. It has no dependencies. |
| `pmd.font` | Reads the tables of a font file and makes smaller font files. |
| `pmd.style` | Reads the style section and works out the style of each element. |
| `pmd.layout` | Lays a document out on pages, records and confirms the layout section, and writes the pages as PDF or SVG. |
| `pmd.compile` | Compiles a Markdown file to a PMD file. |
| `pmd.cli` | The `pmd` command. |
| `pmd.web` | The same code as a WebAssembly module, for viewers on the web. |

These do what the Rust project has crates of others for. Nothing outside this repository is needed but the standard library.

| Package | What it does | In place of |
|:--|:--|:--|
| `pmd.shape` | Reads font files, and finds the glyphs of a text and their places. | `harfrust` |
| `pmd.markdown` | Reads CommonMark, with tables, footnotes, struck text and task lists. | `pulldown-cmark` |
| `pmd.unicode` | Says where a line may end and which script a character is of. | `unicode-linebreak`, `unicode-script` |
| `pmd.flate` | Reads and writes zlib streams. In the Rust project it is part of the layout. | |

`pmd.testing` holds what the tests share.

## Build

Install version 0.0.28 of the Blood toolchain, the one that `workspace.blood` pins:

```
curl -fsSL https://blood-lang.org/install.sh | sh -s -- --version 0.0.28
export PATH="$HOME/.blood/bin:$PATH"
```

It needs macOS 15 or later on Apple silicon with the Xcode Command Line Tools, or Linux with Clang 16 or later. Then:

```
git clone --recurse-submodules https://github.com/portable-markdown/pmd-blood.git
cd pmd-blood
blood build pkg/cli/main.blood -o build/pmd
```

The specification and the sample documents are in the `spec` directory, which is the [`spec`](https://github.com/portable-markdown/spec) repository as a submodule. The tests read the samples from there. In a clone without it, run `git submodule update --init`.

## Use

```
pmd <command> <file> [<output>] [<name>=<value>...]
```

| Command | What it does |
|:--|:--|
| `check` | Reports whether the file is valid PMD. If it has a layout section, also whether that is the layout of the document. |
| `json` | Prints the document's structure as JSON. |
| `layout` | Prints the layout section that the document's layout gives. |
| `record` | Writes the file to `<output>` with its layout in the layout section. |
| `pdf` | Writes the pages as the PDF file `<output>`. |
| `svg` | Writes each page as an SVG file into the directory `<output>`. |
| `recalc` | Writes the file to `<output>` with every cell that a formula is about holding what the formula gives. |
| `fill` | Writes the file to `<output>` with each form field `<name>` holding `<value>`: `pmd fill form.pmd filled.pmd email=ada@example.org day-1=yes`. `<name>=` empties a field. |
| `compile` | Writes a Markdown file as the PMD file `<output>`: `pmd compile notes.md notes.pmd`. A third argument is a style sheet to use in place of the built-in one. |

The README of [`pmd-rs`](https://github.com/portable-markdown/pmd-rs#use) says more about each, and about [what the compiler makes of Markdown](https://github.com/portable-markdown/pmd-rs#from-markdown). It holds for this program too.

## On the web

`pkg/web` builds to a WebAssembly module that imports nothing:

```
blood build pkg/web --emit cdylib --target wasm32-unknown-unknown --opt z -o build/pmd_web.wasm
```

Its functions are those of the module that `pmd-rs` builds, so the JavaScript of [`pmd-web`](https://github.com/portable-markdown/pmd-web) works with it as it is. The build needs `wasm-ld`, which comes with LLVM. If it is not on the path, `BLOOD_WASM_LD` names it. The one that rustup installs works too: it is `lib/rustlib/<host>/bin/gcc-ld/wasm-ld` in the directory that `rustc --print sysroot` prints.

## Tests

```
just check
```

That typechecks all packages, runs the lint rules and the tests, checks that the constants that hold files are those of the files, builds the program and the WebAssembly module, and stops at the first that fails. `just --list` gives a recipe for each, such as `just test`. It needs [`just`](https://github.com/casey/just). GitHub runs the same check on every push and pull request (`.github/workflows/check.yml`).

The layout of each sample is recorded in `pkg/layout/recorded`, and how the parser reads each example of the CommonMark specification in `pkg/compile/commonmark/readings.txt`. Both are the files of `pmd-rs`: a line that changes here is a difference from the reference.

Files that the program holds, such as the fonts and the built-in style sheet, are constants in files that `just embed` writes. Run it after a change to one of them.

## Beside the reference

`tools/compare.blood` runs this program and the Rust one with the same arguments, on files that you name, and compares what they print, the status they end with, and every file they write:

```
export CARGO_PROFILE_RELEASE_LTO=true CARGO_PROFILE_RELEASE_CODEGEN_UNITS=1
cargo install --locked portable-markdown@0.1.0
blood run tools/compare.blood -- build/pmd ~/.cargo/bin/pmd spec/samples/*.pmd spec/samples/invalid/*.pmd README.md
```

The two settings are those that the Rust project builds with. Without them, `harfrust` 0.16.2 gives other widths to words that start with a mark, in some fonts with Apple's tables `morx` or `mort`.

These differences are known:

- **Fonts that the specification does not allow.** It allows TrueType and CFF outlines, and no colour fonts. The Rust program also draws outlines from the table `VARC`, and in a colour font that does not say where accents go, it puts them by the pictures of the letters. This one does neither.
- **Some damaged fonts.** When the tables of a font are broken in certain ways, `harfrust` reaches a limit, and what it gives then depends on the texts that it shaped before. Glyphs and their places can differ there. Working fonts stay far below these limits.
- **Arcs in an SVG image.** The last digit of a point on an arc can differ, because a sine is rounded in another way.
- **A reader that stops early.** When the program that reads the output ends first, as in `pmd json notes.pmd | head -1`, this one ends quietly and the Rust one panics.
- **Disks on a Mac that are not APFS.** A file that is replaced there loses its Finder tags.

## Licence

MIT. See [`LICENSE`](LICENSE). Some parts come from the work of others and are under other licences: [`THIRD-PARTY.md`](THIRD-PARTY.md) names them.
