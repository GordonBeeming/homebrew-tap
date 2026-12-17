cask "drive" do
  version "0.0.5"
  sha256 "1388e1b464efcdf3896c38b7d4cacb567f771f0e6191ec1bdcbe31f56307f863"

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

      drive login --api https://<your Drive server>
      drive service install

    Then turn on the File Provider extension: open System Settings, go to
    Login Items & Extensions, find File Providers and enable Drive.

    Drive shows in Finder once a mount is attached:

      drive mount create <name>
      drive mount attach <name> --at <path>

    The full guide: https://github.com/GordonBeeming/drive/blob/main/docs/setup.md

    Synced files live under ~/Library/CloudStorage/Drive-<mount>. Uninstalling
    does not remove them.
  EOS
end
