<h1>
  <a href="https://github.com/virtualplain"><picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/virtual-plain-dark.svg">
    <img src=".github/assets/virtual-plain.svg" alt="" width="32" height="32" align="absmiddle">
  </picture> Virtual Plain</a> Homebrew tap
</h1>

You’ll need [Homebrew](https://brew.sh/) on a Mac with Apple silicon or on x86-64 Linux.

## Install pplz

[pplz](https://github.com/virtualplain/pplz) lets you browse files in an interactive menu and shows the command for each action.

```sh
brew install virtualplain/tap/pplz
pplz --version
pplz list
```

Run `pplz` to open the menu. [Set up your shell](https://github.com/virtualplain/pplz#change-directory-and-complete-commands) for directory navigation and Tab completion. To update, run `brew upgrade pplz`.

## Install Forgetmenot

[Forgetmenot](https://github.com/virtualplain/forgetmenot) lets you save short notes and find them by meaning, offline.

```sh
brew install virtualplain/tap/forgetmenot
fmn --version
```

You should see `fmn` followed by the installed version. To update it, run `brew upgrade forgetmenot`.

### Find a note by meaning

Save a decision, then ask about it in different words.

```sh
fmn remember "We chose SQLite so the app can run offline."
fmn recall "Why did we pick this database?"
```

The results include “We chose SQLite so the app can run offline.” The note never mentions “database”.

### Switch from the personal tap

If you installed Forgetmenot from `tcooper-uk/tap`, run these commands to switch to Virtual Plain’s tap.

```sh
brew uninstall tcooper-uk/tap/forgetmenot
brew install virtualplain/tap/forgetmenot
```

## Install Straddle

[Straddle](https://virtualplain.cc/straddle/) runs your coding agent in an isolated Linux microVM on your Mac. It needs Apple silicon and macOS 15 or later. There is no Linux build.

```sh
brew install virtualplain/tap/straddle
straddle --help
```

Run `straddle go` in a Git project to start. To update, stop your microVMs, then run `straddle daemon stop` and `brew upgrade straddle`.

## Get help

Check the installation guide for [pplz](https://github.com/virtualplain/pplz#install), [Forgetmenot](https://github.com/virtualplain/forgetmenot#install) or [Straddle](https://github.com/virtualplain/straddle-releases#install), or [report a problem with the tap](https://github.com/virtualplain/homebrew-tap/issues). Include your operating system, the command you ran and the error message. Remove credentials and private notes before sharing output.

## Maintain the formulae

The [Update formula workflow](https://github.com/virtualplain/homebrew-tap/actions/workflows/update-formula.yml) checks [Forgetmenot](Formula/forgetmenot.rb), [pplz](Formula/pplz.rb) and [Straddle](Formula/straddle.rb) every six hours. Forgetmenot and pplz follow their latest stable GitHub release. Straddle follows [stable.txt](https://virtualplain.cc/straddle/releases/stable.txt), which the install script also reads. If one update fails, the others can still succeed.

For a new version, the workflow opens a pull request. Check the version and the SHA-256, then merge it. If you close it, the workflow doesn’t open it again.

To run it manually on `main`, select `all` or a single formula. Leave the version blank for the latest release. To select a specific release, choose one formula and enter its version without the `v` prefix, such as `0.1.0`. The next scheduled run follows the latest release again.
