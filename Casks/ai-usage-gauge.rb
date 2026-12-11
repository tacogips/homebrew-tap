cask "ai-usage-gauge" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.8.0"
  sha256 arm:   "df29a1f84cb6b08522489a9af35648cbe94132280ef69cde8c034d980748f09a",
         intel: "e7a615c5db5983fbf0d9a3b72d7676cce4892127a7f70d702902880d17792651"

  url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.8.0/ai-usage-gauge-#{version}-#{arch}.dmg"
  name "AI Usage Gauge"
  desc "Menu bar gauge for Claude Code, Codex, and Antigravity subscription limits, credits, and costs"
  homepage "https://github.com/tacogips/ai-usage-gauge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "AIUsageGauge.app"
  binary "#{appdir}/AIUsageGauge.app/Contents/MacOS/ai-usage-gauge", target: "ai-usage-gauge"

  caveats do
    <<~EOS
      The app and native dashboard are signed and notarized with Apple Developer ID.
      Local usage is computed natively in Rust without requiring a local ccusage CLI.
    EOS
  end
end
