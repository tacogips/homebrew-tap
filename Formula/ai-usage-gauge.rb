class AiUsageGauge < Formula
  desc "Dashboard and CLI for Claude, Codex, and Antigravity usage and costs"
  homepage "https://github.com/tacogips/ai-usage-gauge"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.9.1/ai-usage-gauge-0.9.1-darwin-arm64.tar.gz"
      sha256 "38b34c75b556278648dedcb6d4d146abfe8d45b3e7d23d3237979ac0db5fbc9b"
    else
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.9.1/ai-usage-gauge-0.9.1-darwin-x64.tar.gz"
      sha256 "881f4de944b23962f55a67afe33cc89f1b6810d2c3a722aa6110e69def3dacfb"
    end
  end

  def install
    bin.install "bin/ai-usage-gauge"
    bin.install "bin/ai-usage-gauge-app"
    share.install "share/ai-usage-gauge" if File.directory?("share/ai-usage-gauge")
  end

  test do
    assert_match "0.9.1", shell_output("#{bin}/ai-usage-gauge --version")
  end
end
