cask "ai-usage-gauge" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.6.1"
  sha256 arm:   "da67aae901a463cb8f0e6c460543388342a4206ff6c7d43bbebaa97332bfe125",
         intel: "4b87739109cee73622ec7cf40f875dac6256db112c7477dccd106bb611e726a4"

  url "https://github.com/tacogips/ai-usage-gauge/releases/download/v0.6.1/ai-usage-gauge-#{version}-#{arch}.dmg"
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
