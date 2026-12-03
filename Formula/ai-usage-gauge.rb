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
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.7.0/ai-usage-gauge-0.7.0-darwin-arm64.tar.gz"
      sha256 "80d823a3043993313669331445eca56c2df56bdb0f3f666a7ebcda36ec62b3a4"
    else
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.7.0/ai-usage-gauge-0.7.0-darwin-x64.tar.gz"
      sha256 "79c4e0c74ade046690edf982dd5f7346aa3bffe085027e9ed00d527c585dd0be"
    end
  end

  def install
    bin.install "bin/ai-usage-gauge"
    bin.install "bin/ai-usage-gauge-app"
    share.install "share/ai-usage-gauge"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/ai-usage-gauge --version")
  end
end
