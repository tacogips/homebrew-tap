cask "ai-usage-gauge" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.11.0"
  sha256 arm:   "c741676ebed3383e9dd6bb4772822cfa4c23349b596dd6e220990f4f64351066",
         intel: "d31045f21add3914f7bc7dbbb6fb965e90fd6abcdf1063820946021733da7a42"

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
