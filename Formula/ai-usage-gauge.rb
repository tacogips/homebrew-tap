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
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.8.0/ai-usage-gauge-0.8.0-darwin-arm64.tar.gz"
      sha256 "5094426e0c9ce7b5916bf6b7d1a0f3ed532e0eb690298ef2ecc20f661e1e4caf"
    else
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.8.0/ai-usage-gauge-0.8.0-darwin-x64.tar.gz"
      sha256 "88610a95c94b51e9291b28be60846826e2c9882c76d04ebe9b71ef3f18ce8afa"
    end
  end

  def install
    bin.install "bin/ai-usage-gauge"
    bin.install "bin/ai-usage-gauge-app"
    share.install "share/ai-usage-gauge"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/ai-usage-gauge --version")
  end
end
