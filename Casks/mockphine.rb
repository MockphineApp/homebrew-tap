cask "mockphine" do
  version "0.7.2"
  sha256 "cf0f5401e5ce0c96d3becb13d008d1358f173222259bd11b541998bc5967957d"

  url "https://github.com/MockphineApp/Mockphine/releases/download/v#{version}/Mockphine_#{version}_arm64.dmg"
  name "Mockphine"
  desc "Native API workbench with a bundled CLI"
  homepage "https://mockphine.com/"

  livecheck do
    url "https://github.com/MockphineApp/Mockphine"
    strategy :github_latest
  end

  auto_updates true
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
