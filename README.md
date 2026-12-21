# Mockphine Homebrew tap

```sh
brew tap mockphineapp/tap
brew trust mockphineapp/tap
brew install --cask mockphineapp/tap/mockphine
```

This installs Mockphine.app and links the bundled `mockphine` CLI. After that, the app updates itself through Sparkle.

Every Mockphine release publishes `mockphine.rb` next to the notarized DMG on the
[releases page](https://github.com/MockphineApp/Mockphine/releases). To ship a release here, copy that file to `Casks/mockphine.rb`.
