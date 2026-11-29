# wat

A short lightning talk on C and JavaScript weirdness, inspired by Gary Bernhardt's [Wat](https://www.destroyallsoftware.com/talks/wat). Most of it is a live demo in a terminal.

- `slides.sh` has the title and closing slides plus the two REPL helpers.
- `script.md` is the talk: what to type, what comes back, and what to say.

## Requirements

- bash or zsh
- `clang-repl` from LLVM, for the C part
- Node.js, for the JavaScript part

## Running it

```sh
source ./slides.sh
wat     # title slide
crepl   # C REPL with stdio.h preloaded and warnings off
jsc     # Node REPL without inline result previews
thx     # closing slide
```

Then follow `script.md`. The C `printf` demos assume x86-64 Linux. On ARM, varargs go through different registers and the output won't match.

## License

[MIT](LICENSE)
