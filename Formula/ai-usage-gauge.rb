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
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.6.1/ai-usage-gauge-0.6.1-darwin-arm64.tar.gz"
      sha256 "2eb94900e8406d213aaa6a8136c0c1ca298593e0b137d73fb10e173a9d084923"
    else
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.6.1/ai-usage-gauge-0.6.1-darwin-x64.tar.gz"
      sha256 "45cf6d9374d3b1d250f9e8c4ca86409d62ac5c6121b09940d8e259241851435b"
    end
  end

  def install
    bin.install "bin/ai-usage-gauge"
    bin.install "bin/ai-usage-gauge-app"
    share.install "share/ai-usage-gauge"
  end

  test do
    assert_match "0.6.1", shell_output("#{bin}/ai-usage-gauge --version")
  end
end
