cask "ai-usage-gauge" do
  version "0.11.2"
  sha256 "c34cfe955a89f3d507ecc8e9341688655db261197c36c899018ddc17d9cd1a94"

  url "https://github.com/tacogips/ai-usage-gauge/releases/download/v#{version}/ai-usage-gauge-#{version}-darwin-arm64.dmg"
  name "AI Usage Gauge"
  desc "Menu bar gauge for Claude Code, Codex, and Antigravity subscription limits, credits, and costs"
  homepage "https://github.com/tacogips/ai-usage-gauge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "AIUsageGauge.app"
  binary "#{appdir}/AIUsageGauge.app/Contents/MacOS/ai-usage-gauge-app", target: "ai-usage-gauge"

  caveats do
    <<~EOS
      The app and native dashboard are signed and notarized with Apple Developer ID.
      Local usage is computed natively in Odin without requiring a local ccusage CLI.
    EOS
  end
end
