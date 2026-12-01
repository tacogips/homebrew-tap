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
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.6.2/ai-usage-gauge-0.6.2-darwin-arm64.tar.gz"
      sha256 "d08be17496f40bda587c77ab9e991fac7ddd586f2455d5b84721e4599e548d19"
    else
      url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.6.2/ai-usage-gauge-0.6.2-darwin-x64.tar.gz"
      sha256 "3a4ae96c645c0317ecd69ffa7192cb5a58744da92645fc19d1088a4b53f669c3"
    end
  end

  def install
    bin.install "bin/ai-usage-gauge"
    bin.install "bin/ai-usage-gauge-app"
    share.install "share/ai-usage-gauge"
  end

  test do
    assert_match "0.6.2", shell_output("#{bin}/ai-usage-gauge --version")
  end
end
