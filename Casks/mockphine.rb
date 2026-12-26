cask "mockphine" do
  version "0.8.0"
  sha256 "e2cb53e0121d46e519bea17bcc1ae8b9d72e26cdfaa8f450cf977b37c84a49d4"

  url "https://github.com/MockphineApp/Mockphine/releases/download/v#{version}/Mockphine_#{version}_arm64.dmg"
  name "Mockphine"
  desc "Native API workbench with a bundled CLI"
  homepage "https://mockphine.com/"

  livecheck do
    url "https://github.com/MockphineApp/Mockphine"
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "mockphine-cli"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mockphine.app"
  binary "#{appdir}/Mockphine.app/Contents/Helpers/mockphine"

  zap trash: [
    "~/Library/Application Support/Mockphine",
    "~/Library/Caches/com.mockphine.app",
    "~/Library/HTTPStorages/com.mockphine.app",
    "~/Library/Preferences/com.mockphine.app.plist",
    "~/Library/Saved Application State/com.mockphine.app.savedState",
  ]
end
