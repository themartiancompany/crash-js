[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (--------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026  Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (--------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the GNU Affero)
[comment]: <> (General Public License as published by the Free)
[comment]: <> (Software Foundation, either version 3 of the License.)

[comment]: <> (This program is distributed in the hope that it)
[comment]: <> (will be useful, but WITHOUT ANY WARRANTY;)
[comment]: <> (without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.)
[comment]: <> (See the)
[comment]: <> (GNU Affero General Public License for more details.)

[comment]: <> (You should have received a copy of)
[comment]: <> (the GNU Affero General Public)
[comment]: <> (License along with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# Crash JavaScript

A collection of JavaScript utility functions and
programs which allows one to write Javascript
same as Bash programs, in particular,
written using the
[Crash Bash](
  https://crash-bash.humaninstrumentalityproject.org)
library which work both in a Node.js as well as a browser
environment without any code changes.

To implement file system functions
the library depends on the `node:fs`
module
[`tmcfs`](
  https://github.com/themartiancompany/tmcfs)
override.

The `node:process` module is provided by
[`process-browserify`](
  https://github.com/themartiancompany/process-browserify).

Some GNU coreutils utilities like the `split` function
are provided by
[`tmcsplit`](
  https://github.com/themartiancompany/tmcsplit).

It also implements some native Python functions
such as `enumerate`, `print` and `range`.

This library is being used by most of
Human Instrumentality Project (HIP)
JavaScript programs.

## Installation

If you are browsing this document from
[`crash-js.humaninstrumentalityproject.org`](
  https://crash-js.humaninstrumentalityproject.org),
the library is already included and you can
test its usage by calling its functions
from your browser's Javascript console
directly.

If you wish to use the library in a project,
it can be built and installed
from source using GNU Make.

```bash
make
make \
  install
```

or from the
[NPM Registry](
  https://www.npmjs.com/package/crash-js)

```bash
npm \
  install \
    "crash-js"
```

Upon installation a pre-built browser-compatible
single file webpack one can simply open
from a browser can be found in
`dist/crash-js.js` in the
Node.js module directory.

The library is officially published on the
the uncensorable
[Ur](
  https://ur.humaninstrumentalityproject.org)
user repository and application store as
`libcrash-js`.
The source code is published on the
[Ethereum Virtual Machine File System](
  https://github.com/themartiancompany/evmfs)
so it can't possibly be taken down.

To install it from there just type

```bash
ur \
  libcrash-js
```

A censorable HTTP Github mirror of the universal recipe
(its
[Gur](
  https://github.com/themartiancompany/gur)) is hosted on
[libcrash-js-ur](
  https://github.com/themartiancompany/libcrash-js-ur).

A source code mirror can instead be found on
[`themartiancompany/crash-js`](
  https://github.com/themartiancompany/crash-js).

Be aware as any censorable mirror it could go offline at any time.


## Documentation

Crash Javascript library documentation in HTML format
can be consulted in HTTP on
[`crash-js.docs.humaninstrumentalityproject.org`](
  https://crash-js.docs.humaninstrumentalityproject.org).

A mirror of the documentation is published on
the
[Github pages](
  https://themartiancompany.github.io/crash-js-docs)
of the `docs` documentation source code
submodule Github mirror from The Martian Company at
[`crash-js-docs`](
  https://github.com/themartiancompany/crash-js-docs).

Documentation source is written in Markdown and
ReSTructured text.

Many programs using the Crash Bash
library also use the Crash Javascript
library because programs written with them
are written same way so it's very easy
to port them.

An example program using both this library and the
[Crash Bash](
  https://crash-bash.humaninstrumentalityproject.org)
library,
[ahsi](
  https://github.com/themartiancompany/ahsi),
is been made available as a submodule in the
`examples` directory.

#### Manuals

Manual entries for the library
can be consulted using the `man` utility and are
automatically installed with the program.

```bash
man \
  libcrash-js
```

The library manuals can be browsed in HTML format on
[`crash-js.man.humaninstrumentalityproject.org`](
  https://crash-js.man.humaninstrumentalityproject.org).

A mirror is available on the
[Github Pages](
  https://themartiancompany.github.io/crash-js-man). 
of the `man` documentation source code
submodule Github mirror from The Martian Company at
[`crash-js-man`](
  https://github.com/themartiancompany/crash-js-man).


## Contributing

Bugs can be reported on the
[issues tracker](
  https://github.com/themartiancompany/crash-js/issues)
of
[Gur](
  https://github.com/themartiancompany/gur)
source repository
[mirror](
  https://github.com/themartiancompany/crash-js)
for the software now.

The library uses ESLint to build so all
merge requests are of course required
to pass the test.

Contributing to the software may be eligible
to a free purchase of the corresponding
[Ur](
  https://ur.humaninstrumentalityproject.org)
for the package by
[The Martian Company](
  https://github.com/themartiancompany).


## License

Crash JavaScript is released by Pellegrino Prevete
under the terms of the
[GNU Affero General Public License version 3](
  COPYING).

- [Authors](
    AUTHORS.rst)
