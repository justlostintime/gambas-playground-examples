# Gambas Playground examples

The examples of the Gambas Playground, a website where Gambas code could be written, run and shared.
The site is shut down. Its examples were kept as anonymous GitHub gists, which nobody can look after any more,
so here is a copy of each one: 108 small Gambas programs.

- `examples/` - one program per file, each with a `Main()`
- `index.tsv` - one line per example: its name, its file in `examples/`, the number of the gist it was copied from
  (`https://gist.github.com/<number>`), with a tab between them

The programs are copies of the gists, with these changes:

- each one starts with a line that names Charlie Ogier, the author of most of them (the gists do not say which few are
  by others)
- *Count to ten* and *Empty XML document* came from the playground's old help page as bare lines: they were put inside
  a `Main()`
- *Sorting algorithms/Bubble sort* and *Sorting algorithms/Cocktail sort* have the number 448 in their list, too big for
  a `Byte`: the list is a `Short[]` now
- *Knuth shuffle* had `Print ...; Else` on one line, which the compiler refuses: the `If` is on lines of its own now

[gsh](https://github.com/justlostintime/gsh), the Gambas shell, uses these files in its `playground` command.

## Credits and licence

The playground was made by Adrien Prokopowicz, Matthew Collins and Charlie Ogier:
[Matthew-Collins/gambas-playground](https://github.com/Matthew-Collins/gambas-playground), MIT licence, see `LICENSE`.
The gists themselves have no author's name or licence of their own. Many are solutions to tasks of
[Rosetta Code](https://rosettacode.org). If one is yours and you want your name on it, or want it removed, open an issue.
