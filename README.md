# Brainwires Homebrew tap

```sh
brew tap brainwires/tap
brew trust --cask brainwires/tap/qutty   # Homebrew 7+ asks you to trust casks from other taps
brew install --cask brainwires/tap/qutty
brew install brainwires/tap/denext       # the denext CLI (macOS and Linux)
```

| Cask    | App                                                         |
| ------- | ----------------------------------------------------------- |
| `qutty` | [Qutty](https://qutty.org/), a tiling terminal for macOS |

| Formula  | Tool                                                        |
| -------- | ----------------------------------------------------------- |
| `denext` | [denext](https://denext.dev/), a write-once framework for Deno |

The `qutty` cask is updated automatically by Qutty's release workflow, and the `denext` formula by denext's.
