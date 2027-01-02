cask "drive" do
  version "0.0.10"
  sha256 "be2995eba6a100d248dea04fb5e73e2a95481fbbf06d7fee3a7708298a347b75"

  url "https://github.com/GordonBeeming/drive/releases/download/v#{version}/Drive-#{version}.dmg"
  name "Drive"
  desc "Hot and cold file sync over Azure Blob Storage"
  homepage "https://github.com/GordonBeeming/drive"

  depends_on macos: :sequoia

  app "Drive.app"
  installer script: {
    executable: "drive-homebrew-setup.sh",
    args:       ["prepare", staged_path.to_s, appdir.to_s, "dev.drivesync.Drive"],
    sudo:       false,
  }
  binary "#{appdir}/Drive.app/Contents/Helpers/drive"

  postflight_steps do
    run "/bin/bash",
        args:         ["{{staged_path}}/drive-homebrew-setup.sh", "finish", "{{staged_path}}"],
        must_succeed: false,
        print_stdout: true
  end

  uninstall early_script: {
              executable:   "/bin/bash",
              args:         ["#{staged_path}/drive-homebrew-setup.sh", "remove", staged_path.to_s, appdir.to_s],
              must_succeed: false,
              sudo:         false,
            },
            quit:         "dev.drivesync.Drive"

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

    If macOS asks you to enable Drive, open System Settings, go to Login Items
    & Extensions, and enable Drive under File Providers.

    Drive shows in Finder once a mount is attached:

      drive mount create <name>
      drive mount attach <name> --at <path>

    The full guide: https://github.com/GordonBeeming/drive/blob/main/docs/setup.md

    Synced files live under ~/Library/CloudStorage/Drive-<mount>. Uninstalling
    does not remove them.
  EOS
end
