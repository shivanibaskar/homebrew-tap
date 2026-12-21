class Agystatus < Formula
  desc "Blazing-fast, width-aware native status line for Google Antigravity CLI (agy) & Claude Code"
  homepage "https://github.com/shivanibaskar/agystatus"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shivanibaskar/agystatus/releases/download/v0.2.0/agystatus_0.2.0_darwin_arm64.tar.gz"
      sha256 "56f0208711cb1e046fe20f898012ac5617b88a56d59754d113c05e354971f5ce"
    else
      url "https://github.com/shivanibaskar/agystatus/releases/download/v0.2.0/agystatus_0.2.0_darwin_amd64.tar.gz"
      sha256 "0baa79103f50b5acd1240ba7a3d022bba19b197066843a55a84b4c814a93cb52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shivanibaskar/agystatus/releases/download/v0.2.0/agystatus_0.2.0_linux_arm64.tar.gz"
      sha256 "b4e533b04ae292ed3c99ac4591d7bbc13ec2e8e0a0e48437e9ead3294366f07c"
    else
      url "https://github.com/shivanibaskar/agystatus/releases/download/v0.2.0/agystatus_0.2.0_linux_amd64.tar.gz"
      sha256 "63ae95d1c057d45563e85356ebf38a7ceed886fd2ad53a149bab3b4ff30b85ea"
    end
  end

  def install
    bin.install "agystatus"
  end

  def caveats
    <<~EOS
      Run `agystatus init` to wire agystatus into Antigravity CLI (agy),
      or run `agystatus` to launch the interactive live-preview TUI.
    EOS
  end

  test do
    assert_match "agystatus", shell_output("#{bin}/agystatus version")
  end
end
