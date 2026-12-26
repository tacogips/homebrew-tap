cask "ai-usage-gauge" do
  version "0.10.2"
  sha256 "37f215bbe27090c6acf4b37ad6379aeb95ca2210320923781d5da2b8999888ae"

  url "https://github.com/tacogips/ai-usage-gauge/releases/download/v#{version}/ai-usage-gauge-#{version}-darwin-arm64.dmg"
  name "AI Usage Gauge"
  desc "Menu bar gauge for Claude Code, Codex, and Antigravity subscription limits, credits, and costs"
  homepage "https://github.com/tacogips/ai-usage-gauge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AIUsageGauge.app"
  binary "#{appdir}/AIUsageGauge.app/Contents/MacOS/ai-usage-gauge-app", target: "ai-usage-gauge"

  caveats do
    <<~EOS
      The app and native dashboard are signed and notarized with Apple Developer ID.
      Local usage is computed natively in Odin without requiring a local ccusage CLI.
    EOS
  end
end
