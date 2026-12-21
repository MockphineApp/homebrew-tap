# Mockphine Homebrew tap

```sh
brew tap mockphineapp/tap
brew trust mockphineapp/tap
brew install --cask mockphineapp/tap/mockphine
```

This installs Mockphine.app and links the bundled `mockphine` CLI. After that, the app updates itself through Sparkle.

Homebrew loads a cask from a tap outside its own repository only after the Mac has added and trusted that tap, which is why the first two commands are there.

Each Mockphine release updates `Casks/mockphine.rb` once its [GitHub Release](https://github.com/MockphineApp/Mockphine/releases) is public.
