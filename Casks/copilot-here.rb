# typed: false
# frozen_string_literal: true

cask "copilot-here" do
  version "2026.12.26.1"

  on_arm do
    url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.1-1f1011e/copilot_here-osx-arm64.tar.gz"
    sha256 "f650e263e6f4007787846e6ad938b4d258334cb7505f731445a0a076877031d3"
  end

  on_intel do
    url "https://github.com/GordonBeeming/copilot_here/releases/download/cli-v2026.12.26.1-1f1011e/copilot_here-osx-x64.tar.gz"
    sha256 "5b3209f0e60b5a814c96a3a0c47267644de5410e60576feb02b2f6e8104d7237"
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
