# homebrew-tap

## One More VM

A small VM manager for local development.

[https://github.com/rhoboro/omvm](https://github.com/rhoboro/omvm)

```sh
brew install rhoboro/tap/omvm
```

## Bottles

A pull request that changes a formula builds bottles on `macos-15` and `macos-26`. When its checks pass, run the `brew pr-pull` workflow with the pull request number. It uploads the bottles to GitHub Releases and pushes the `bottle do` block to `main`.
