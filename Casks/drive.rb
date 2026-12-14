cask "drive" do
  version "0.0.3"
  sha256 "d16ce64f6d5412c930884730512de3954e79c8c148555367816ad3858ade272d"

  url "https://github.com/GordonBeeming/drive/releases/download/v#{version}/Drive-#{version}.dmg"
  name "Drive"
  desc "Hot and cold file sync over Azure Blob Storage"
  homepage "https://github.com/GordonBeeming/drive"

  depends_on macos: :sequoia

  app "Drive.app"
  binary "#{appdir}/Drive.app/Contents/Helpers/drive"

  postflight do
    system_command "/usr/bin/gktool",
                   args:         ["scan", "#{appdir}/Drive.app"],
                   must_succeed: true
  end

  uninstall launchctl: "dev.drivesync.service",
            quit:      "dev.drivesync.Drive"

  zap trash: [
    "~/Library/Application Support/drive",
    "~/Library/Caches/drive",
    "~/Library/LaunchAgents/dev.drivesync.service.plist",
    "~/Library/Logs/drive",
    "~/Library/Preferences/dev.drivesync.Drive.plist",
  ]

  caveats <<~EOS
    Finish setting up Drive:

      drive login
      drive service install

    Then turn on the File Provider extension: open System Settings, go to
    Login Items & Extensions, find File Providers and enable Drive.

    Synced files live under ~/Library/CloudStorage/Drive-<mount>. Uninstalling
    does not remove them.
  EOS
end
