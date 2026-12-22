# Mockphine Homebrew tap

```sh
brew tap mockphineapp/tap
brew trust mockphineapp/tap
brew install --cask mockphine
```

This installs Mockphine.app and links the bundled `mockphine` CLI. After that, the app updates itself through Sparkle.

Homebrew loads a cask from a tap outside its own repository only after the Mac has added the tap and trusted the tap or the cask. The first two commands add and trust the whole tap, which is the recommended way.

Each Mockphine release updates `Casks/mockphine.rb` once its [GitHub Release](https://github.com/MockphineApp/Mockphine/releases) is public.
