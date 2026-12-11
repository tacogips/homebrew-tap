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
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.9.0/ai-usage-gauge-0.9.0-darwin-arm64.tar.gz"
      sha256 "28bd99d69c44d2de978940146def30aba96c389cc6ec8bfe9e2ccd6619283393"
    else
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.9.0/ai-usage-gauge-0.9.0-darwin-x64.tar.gz"
      sha256 "302ec8b09c7d760db25a787fd73937262754324cd8c3e9dce3d02cba51308590"
    end
  end

  def install
    bin.install "bin/ai-usage-gauge"
    bin.install "bin/ai-usage-gauge-app"
    share.install "share/ai-usage-gauge" if File.directory?("share/ai-usage-gauge")
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/ai-usage-gauge --version")
  end
end
