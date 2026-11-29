cask "myterm" do
  version "1.0.0"
  sha256 "6d979e5e2d06a017f080e716b17b131830846c4ae2698f8d8a2f54bef37f11b5"

  url "https://github.com/GordonBeeming/myterm/releases/download/v#{version}/myterm-#{version}-aarch64.dmg"
  name "MyTerm"
  desc "Native macOS workspaces for terminal and browser tabs"
  homepage "https://github.com/GordonBeeming/myterm"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "myterm.app"

  caveats do
    <<~EOS
      Uninstalling the app keeps your MyTerm configuration and local server data.
    EOS
  end
end
