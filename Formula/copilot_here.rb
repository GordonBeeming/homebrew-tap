# typed: false
# frozen_string_literal: true

class CopilotHere < Formula
  desc "Run GitHub Copilot CLI in a sandboxed Docker container"
  homepage "https://github.com/GordonBeeming/copilot_here"
  version "2026.12.26.1"
  license "FSL-1.1-MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.1-1f1011e/copilot_here-osx-arm64.tar.gz"
      sha256 "f650e263e6f4007787846e6ad938b4d258334cb7505f731445a0a076877031d3"
    else
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.1-1f1011e/copilot_here-osx-x64.tar.gz"
      sha256 "5b3209f0e60b5a814c96a3a0c47267644de5410e60576feb02b2f6e8104d7237"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.1-1f1011e/copilot_here-linux-arm64.tar.gz"
      sha256 "6b4141e4e0e230c8c7da54a88d49f8c7fb1d501dcab1b1fc1ea15af122202c9e"
    else
      url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.1-1f1011e/copilot_here-linux-x64.tar.gz"
      sha256 "4483742ebcc18cbdce4c9aa639bfbc3f44bc34afeba9c13d1f6d7689b7d58043"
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
