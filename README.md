<h1>
  <a href="https://github.com/virtualplain"><picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/virtual-plain-dark.svg">
    <img src=".github/assets/virtual-plain.svg" alt="" width="32" height="32" align="absmiddle">
  </picture> Virtual Plain</a> Homebrew tap
</h1>

## Install Forgetmenot

[Forgetmenot](https://github.com/virtualplain/forgetmenot) lets you save short notes and find them by meaning, offline. You’ll need [Homebrew](https://brew.sh/) on a Mac with Apple silicon or on x86-64 Linux.

```sh
brew install virtualplain/tap/forgetmenot
fmn --version
```

You should see `fmn` followed by the installed version. To update it, run `brew upgrade forgetmenot`.

## Find a note by meaning

Save a decision, then ask about it in different words.

```sh
fmn remember "We chose SQLite so the app can run offline."
fmn recall "Why did we pick this database?"
```

The results include “We chose SQLite so the app can run offline.” The note never mentions “database”.

## Switch from the personal tap

If you installed Forgetmenot from `tcooper-uk/tap`, run these commands to switch to Virtual Plain’s tap.

```sh
brew uninstall tcooper-uk/tap/forgetmenot
brew install virtualplain/tap/forgetmenot
```

## Get help

Check the [installation guide](https://github.com/virtualplain/forgetmenot#install) or [report a problem with the tap](https://github.com/virtualplain/homebrew-tap/issues). Include your operating system, the command you ran and the error message. Remove credentials and private notes before sharing output.

## Maintain the formula

The [Update formula workflow](https://github.com/virtualplain/homebrew-tap/actions/workflows/update-formula.yml) checks for new Forgetmenot releases every six hours. Maintainers can also run it manually to update the [formula](Formula/forgetmenot.rb) to a specific version.
