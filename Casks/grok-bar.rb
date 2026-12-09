cask "grok-bar" do
  version "0.3"
  sha256 "648246dcb03950712edfefe1ef4d368fa1c860a1337ca867bbcdb1a3957d5467"

  url "https://github.com/gordonbeeming/grok-bar/releases/download/v#{version}/GrokBar-#{version}.dmg"
  name "GrokBar"
  desc "Grok usage limits in the macOS menu bar"
  homepage "https://github.com/gordonbeeming/grok-bar"

  depends_on macos: :sequoia
  depends_on arch: :arm64
  app "GrokBar.app"

  zap trash: [
    "~/Library/Preferences/com.gordonbeeming.GrokBar.plist",
  ]
end
