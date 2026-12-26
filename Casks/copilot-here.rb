# typed: false
# frozen_string_literal: true

cask "copilot-here" do
  version "2026.12.26.2"

  on_arm do
    url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.2-2f494cd/copilot_here-osx-arm64.tar.gz"
    sha256 "b795019b7d81ad4704e6f0671d0d9c017ad11fb208e33ead13852f3ce854ba67"
  end

  on_intel do
    url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.2-2f494cd/copilot_here-osx-x64.tar.gz"
    sha256 "ff2e303213632ca2e8b144b46113ed7287ae84d5f0fb6dda27e4349707961458"
  end

  name "copilot_here"
  desc "Run GitHub Copilot CLI in a sandboxed Docker container"
  homepage "https://github.com/GordonBeeming/copilot_here"

  binary "copilot_here"

  caveats <<~EOS
    copilot_here requires Docker, Podman, or OrbStack to be installed and running.

    To enable the shell function wrapper, run:
      copilot_here --install-shells

    Or manually source the shell script in your profile:
      Bash/Zsh: source "$(brew --prefix)/share/copilot_here/copilot_here.sh"
  EOS
end
