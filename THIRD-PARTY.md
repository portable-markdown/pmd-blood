# Parts that come from others

The rest of this repository is under the MIT licence: see [`LICENSE`](LICENSE).

## The names of characters

[`pkg/pmd/entities.txt`](pkg/pmd/entities.txt) holds the names of characters of the [HTML Standard](https://html.spec.whatwg.org/multipage/named-characters.html), and `entity_names.blood` beside it holds the same. The standard is © WHATWG (Apple, Google, Mozilla, Microsoft), under the [Creative Commons Attribution 4.0 International License](https://creativecommons.org/licenses/by/4.0/).

## The properties of characters

The tables of characters in the files below come from the [Unicode Character Database](https://www.unicode.org/ucd/). Each file names the version of its tables.

- [`pkg/pmd/unicode.blood`](pkg/pmd/unicode.blood): which characters are whitespace and which are punctuation.
- [`pkg/pmd/definitions.blood`](pkg/pmd/definitions.blood): the small letters whose capital form is more than one character.
- [`pkg/unicode/linebreak_data.blood`](pkg/unicode/linebreak_data.blood): how each character behaves at the end of a line.
- [`pkg/unicode/script_data.blood`](pkg/unicode/script_data.blood): the script of each character.
- [`pkg/style/parse.blood`](pkg/style/parse.blood): the letters that are numbers.
- [`pkg/markdown/punctuation.blood`](pkg/markdown/punctuation.blood): which characters are punctuation in Markdown.
- [`pkg/markdown/casefold.blood`](pkg/markdown/casefold.blood): the characters that are compared as two or three others where case does not count.
- [`pkg/compile/case.blood`](pkg/compile/case.blood): the characters around which a sigma ends a word.
- [`pkg/shape/ucd.blood`](pkg/shape/ucd.blood): what shaping needs to know of characters.

They are under this licence:

```
UNICODE LICENSE V3

COPYRIGHT AND PERMISSION NOTICE

Copyright © 1991-2026 Unicode, Inc.

NOTICE TO USER: Carefully read the following legal agreement. BY
DOWNLOADING, INSTALLING, COPYING OR OTHERWISE USING DATA FILES, AND/OR
SOFTWARE, YOU UNEQUIVOCALLY ACCEPT, AND AGREE TO BE BOUND BY, ALL OF THE
TERMS AND CONDITIONS OF THIS AGREEMENT. IF YOU DO NOT AGREE, DO NOT
DOWNLOAD, INSTALL, COPY, DISTRIBUTE OR USE THE DATA FILES OR SOFTWARE.

Permission is hereby granted, free of charge, to any person obtaining a
copy of data files and any associated documentation (the "Data Files") or
software and any associated documentation (the "Software") to deal in the
Data Files or Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, and/or sell
copies of the Data Files or Software, and to permit persons to whom the
Data Files or Software are furnished to do so, provided that either (a)
this copyright and permission notice appear with all copies of the Data
Files or Software, or (b) this copyright and permission notice appear in
associated Documentation.

THE DATA FILES AND SOFTWARE ARE PROVIDED "AS IS", WITHOUT WARRANTY OF ANY
KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT OF
THIRD PARTY RIGHTS.

IN NO EVENT SHALL THE COPYRIGHT HOLDER OR HOLDERS INCLUDED IN THIS NOTICE
BE LIABLE FOR ANY CLAIM, OR ANY SPECIAL INDIRECT OR CONSEQUENTIAL DAMAGES,
OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS,
WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION,
ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THE DATA
FILES OR SOFTWARE.

Except as contained in this notice, the name of a copyright holder shall
not be used in advertising or otherwise to promote the sale, use or other
dealings in these Data Files or Software without prior written
authorization of the copyright holder.
```

## pulldown-cmark

`pkg/markdown` is a port of [`pulldown-cmark`](https://github.com/pulldown-cmark/pulldown-cmark) 0.13.6, under this licence:

```
The MIT License

Copyright 2015 Google Inc. All rights reserved.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
```

## The examples of CommonMark

[`pkg/compile/commonmark/examples.txt`](pkg/compile/commonmark/examples.txt) holds the Markdown of the examples of the [CommonMark specification](https://spec.commonmark.org/) by John MacFarlane, which is under the [Creative Commons Attribution-ShareAlike 4.0 International License](https://creativecommons.org/licenses/by-sa/4.0/), and so is that file.

## harfrust

`pkg/shape` is a port of [`harfrust`](https://github.com/harfbuzz/harfrust) 0.16.2, which is a port of [HarfBuzz](https://github.com/harfbuzz/harfbuzz), under this licence:

```
The MIT License (MIT)

Copyright (c) HarfBuzz developers
Copyright (c) 2020 Yevhenii Reizner

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## read-fonts

The files of `pkg/shape` that read the tables of a font follow [`read-fonts`](https://github.com/googlefonts/fontations) 0.47.0, under this licence:

```
Copyright (c) 2019 Fontations Developers

Permission is hereby granted, free of charge, to any
person obtaining a copy of this software and associated
documentation files (the "Software"), to deal in the
Software without restriction, including without
limitation the rights to use, copy, modify, merge,
publish, distribute, sublicense, and/or sell copies of
the Software, and to permit persons to whom the Software
is furnished to do so, subject to the following
conditions:

The above copyright notice and this permission notice
shall be included in all copies or substantial portions
of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF
ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED
TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT
SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR
IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
DEALINGS IN THE SOFTWARE.
```

## The fonts

The fonts in [`pkg/compile/fonts`](pkg/compile/fonts), which the compiler embeds, are Noto fonts, under the [SIL Open Font License 1.1](pkg/compile/fonts/OFL.txt). So are the `.blood` files there, which hold the same.
