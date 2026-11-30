cask "myterm" do
  version "1.5"
  sha256 "7d7ba8ce88aa3fdd351f7d40c03461497db198d504339f7483c5efe0195b283e"

  url "https://github.com/GordonBeeming/myterm/releases/download/v#{version}/myterm-#{version}-aarch64.dmg"
  name "MyTerm"
  desc "Native macOS workspaces for terminal and browser tabs"
  homepage "https://github.com/GordonBeeming/myterm"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "myterm.app"

  postflight do
    profile = File.join(ENV.fetch("HOME"), "Library/Application Support/myterm/rust-terminal/workspaces")
    app = File.join(appdir, "myterm.app")
    manager = File.join(app, "Contents/MacOS/MyTermServerManager")
    if File.directory?(profile) && File.executable?(manager)
      publisher = 'anchor apple generic and certificate 1[field.1.2.840.113635.100.6.2.6] exists and certificate leaf[field.1.2.840.113635.100.6.1.13] exists and certificate leaf[subject.OU] = "89DBN36T4T"'
      requirement = "=#{publisher} and identifier \"com.gordonbeeming.myterm.server-manager\""
      verified = system_command "/usr/bin/codesign",
                                args: ["--verify", "--strict", "-R", requirement, manager], must_succeed: false
      if verified&.success?
        capabilities = system_command manager, args: ["--help"], must_succeed: false
        if capabilities&.success? && capabilities.stdout.include?("sync-bundled")
          system_command manager, args: ["sync-bundled", "--namespace", profile, "--source-app", app],
                                  must_succeed: false, print_stdout: true
        end
      end
    end
  end

  caveats do
    <<~EOS
      Uninstalling the app keeps your MyTerm configuration and local server data.
      For standalone server setup, see https://github.com/GordonBeeming/myterm/blob/main/docs/MAC_SERVER.md
    EOS
  end
end
