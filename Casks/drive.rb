cask "drive" do
  version "0.0.2"
  sha256 "2de017f352640d0cf5cd9ea76839b0f244997ad493054967dcff163893b6eb10"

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
