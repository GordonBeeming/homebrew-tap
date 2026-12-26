# typed: false
# frozen_string_literal: true

class CopilotHere < Formula
  desc "Run GitHub Copilot CLI in a sandboxed Docker container"
  homepage "https://github.com/GordonBeeming/copilot_here"
  version "2026.12.26.2"
  license "FSL-1.1-MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.2-2f494cd/copilot_here-osx-arm64.tar.gz"
      sha256 "b795019b7d81ad4704e6f0671d0d9c017ad11fb208e33ead13852f3ce854ba67"
    else
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.2-2f494cd/copilot_here-osx-x64.tar.gz"
      sha256 "ff2e303213632ca2e8b144b46113ed7287ae84d5f0fb6dda27e4349707961458"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.2-2f494cd/copilot_here-linux-arm64.tar.gz"
      sha256 "3e25c2b3eb9163f1652a4ef2876d8effd8b4f91a90c07397b412b4082c7fb09b"
    else
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.2-2f494cd/copilot_here-linux-x64.tar.gz"
      sha256 "fa01b411b6bfaa4d6a505b27501d03ca56b5b4a93799eeabd149a844f50d8467"
    end
  end

  def install
    bin.install "copilot_here"
  end

  def caveats
    <<~EOS
      copilot_here requires Docker, Podman, or OrbStack to be installed and running.

      To enable the shell function wrapper, run:
        copilot_here --install-shells

      Or manually source the shell script in your profile:
        Bash/Zsh: source "$(brew --prefix)/share/copilot_here/copilot_here.sh"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/copilot_here --version")
  end
end
