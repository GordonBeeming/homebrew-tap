cask "myterm" do
  version "1.0.1"
  sha256 "5bb4116b6b9bd7d0b68cc98c4493ddfc08a2ba6a4e51f81efbe6006f81cbbf84"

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
