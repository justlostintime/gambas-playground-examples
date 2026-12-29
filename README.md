# Gambas Playground examples

The examples of the Gambas Playground, a website where Gambas code could be written, run and shared.
The site is shut down. Its examples were kept as anonymous GitHub gists, which nobody can look after any more,
so here is a copy of each one: 108 small Gambas programs.

**[Browse the examples](https://justlostintime.github.io/gambas-playground-examples/)** in your web browser.

- `examples/` - one program per file, each with a `Main()`
- `index.tsv` - one line per example: its name, its file in `examples/`, the number of the gist it was copied from
  (`https://gist.github.com/<number>`), with a tab between them

The programs are copies of the gists, with these changes:

- each one starts with a line that names Charlie Ogier, the author of most of them (the gists do not say which few are
  by others)
- below it, a few comment lines explain what the program does (two programs already did that themselves)
- *Count to ten* and *Empty XML document* came from the playground's old help page as bare lines: they were put inside
  a `Main()`
- *Sorting algorithms/Bubble sort* and *Sorting algorithms/Cocktail sort* have the number 448 in their list, too big for
  a `Byte`: the list is a `Short[]` now
- *Primality by trial division* listed 1 as a prime and left out 2; *Box the compass* called 33.75 degrees North East
  by East, it is North East by North
- *Knuth shuffle* had `Print ...; Else` on one line, which the compiler refuses: the `If` is on lines of its own now

## The program: gsh_playground

`app/` has a desktop program to browse, change and run the examples, the code beside its result: from A to Z or in a
suggested learning order, with **Run**, **Stop** (a run ends after 2 minutes in any case), **Reset** and **Help**. Your
copies are in `~/.gsh_desktop_playground`. The code runs as you and can do all that you can do. It is a script for gsh,
works on any X11 desktop, and `app/build-deb.sh` makes its package, `gsh-app-playground`.

[gsh](https://github.com/justlostintime/gsh), the Gambas shell, uses these files in its `playground` command.

## Credits and licence

The program in `app/` is free software, GPL version 2 or later (`app/LICENSE`). The rest of this part is about the
examples.

The playground was made by Adrien Prokopowicz, Matthew Collins and Charlie Ogier:
[Matthew-Collins/gambas-playground](https://github.com/Matthew-Collins/gambas-playground), MIT licence, see `LICENSE`.
The gists themselves have no author's name or licence of their own. Many are solutions to tasks of
[Rosetta Code](https://rosettacode.org). If one is yours and you want your name on it, or want it removed, open an issue.
