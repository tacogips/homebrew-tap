cask "ai-usage-gauge" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.10.3"
  sha256 arm:   "d1fd2a4fc0365d913d6445ee3f16b0077f4f2193b96bfa4eafe55bec016457b8",
         intel: "d92c20a78043121dbba1a6b48672b196cccacaa80225328b66d4c41c1033143e"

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
