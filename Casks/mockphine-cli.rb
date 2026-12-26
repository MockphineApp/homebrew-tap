cask "mockphine-cli" do
  version "0.8.0"
  sha256 "c2478f6018aed082252388a79912a0bb486d058c040ae3f3918665f5a604edfe"

  url "https://github.com/MockphineApp/Mockphine/releases/download/v#{version}/mockphine-cli_#{version}_arm64.zip"
  name "Mockphine CLI"
  desc "Command-line tool for Mockphine workspaces and mock servers"
  homepage "https://mockphine.com/"

  livecheck do
    url "https://github.com/MockphineApp/Mockphine"
    strategy :github_latest
  end

  conflicts_with cask: "mockphine"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  binary "mockphine"

  zap trash: [
    "~/Library/Application Support/Mockphine/license-validation.json",
    "~/Library/Application Support/Mockphine/runtime",
  ]
end
