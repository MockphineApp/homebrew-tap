# Mockphine Homebrew tap

```sh
brew tap mockphineapp/tap
brew trust mockphineapp/tap
brew install --cask mockphine
```

This installs Mockphine.app and links the bundled `mockphine` CLI. After that, the app updates itself through Sparkle.

On a Mac without the app, such as a CI runner, install the CLI alone. Run the same first two commands, then:

```sh
brew install --cask mockphine-cli
```

The `mockphine` cask already links the same command, so the two casks conflict. `brew upgrade --cask mockphine-cli` updates the CLI. Both casks need macOS 26 or later on Apple silicon.

Homebrew loads a cask from a tap outside its own repository only after the Mac has added the tap and trusted the tap or the cask. The first two commands add and trust the whole tap. Homebrew advises to trust only what you need: to trust one cask alone, run `brew trust --cask mockphineapp/tap/mockphine` or `brew trust --cask mockphineapp/tap/mockphine-cli` in place of the second command.

Each Mockphine release updates `Casks/mockphine.rb` and `Casks/mockphine-cli.rb` once its [GitHub Release](https://github.com/MockphineApp/Mockphine/releases) is public.
