# st1vc3/homebrew-tap

Homebrew formulas and casks for st1vc3's apps.

| Install | |
|---|---|
| `brew install st1vc3/tap/lethyn` | [lethyn](https://github.com/st1vc3/lethyn): a Markdown note editor for the terminal with a live, animated link graph ([formula](Formula/lethyn.rb)) |
| `brew install --cask st1vc3/tap/obojeno` | [obojeno](https://github.com/st1vc3/obojeno): wallpaper-driven Material You theming for macOS ([cask](Casks/obojeno.rb)) |

Each app's release workflow writes its formula or cask here when a version is released, with a
deploy key that can push to this repository and nowhere else. The sources are in each app's
repository: lethyn's `packaging/homebrew/`, obojeno's `scripts/cask.sh`.

## Checks

CI (`.github/workflows/ci.yml`) taps this checkout and runs, on macOS:

```sh
brew tap st1vc3/tap "$PWD"          # from a clone of this repository
brew trust st1vc3/tap               # brew audit loads only trusted taps
brew readall --aliases st1vc3/tap
brew style st1vc3/tap
brew audit --strict --online --tap st1vc3/tap
```
