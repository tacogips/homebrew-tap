cask "ai-usage-gauge" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.10.1"
  sha256 arm:   "26c300efca10bcfefaf1eb7a5255d9e58a3702b88a1bd7c9af1d13e0a811175b",
         intel: "32e35c2a8ccf4faba9f20fa599a295e986b075b940dfa084e66afee9c098b131"

  url "https://github.com/tacogips/ai-usage-gauge/releases/download/v#{version}/ai-usage-gauge-#{version}-#{arch}.dmg"
  name "AI Usage Gauge"
  desc "Menu bar gauge for Claude Code, Codex, and Antigravity subscription limits, credits, and costs"
  homepage "https://github.com/tacogips/ai-usage-gauge"

  livecheck do
    url :url
    strategy :github_latest
  end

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
