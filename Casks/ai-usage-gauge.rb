cask "ai-usage-gauge" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.9.0"
  sha256 arm:   "14c79485d3f714acb4fd59243c8ae36cacc36647ab2a1d334e1a1edaa0235c5c",
         intel: "29bbce8c1f64928f72ccab0e937ce31fd5963ca3cf75a883c05247ba3b23aaa8"

  url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.9.0/ai-usage-gauge-#{version}-#{arch}.dmg"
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
