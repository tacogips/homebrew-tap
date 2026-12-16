cask "riela" do
  arch arm: "darwin-arm64"

  version "0.3.15"
  sha256 "0ae15b6b44ce4ee0df35c7d0af5d23491c50306678ce6c07e896a4e18c00a2de"

  url "https://github.com/tacogips/riela/releases/download/v0.3.15/riela-#{version}-#{arch}.dmg"
  name "riela"
  desc "Swift-native workflow runtime with a menu bar app and CLI"
  homepage "https://github.com/tacogips/riela"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "RielaApp.app"
  binary "riela"

  caveats do
    <<~EOS
      This cask installs RielaApp.app and links riela into the native Homebrew prefix for this Mac.
      For the command line tool only, install the formula instead:
        brew install riela
    EOS
  end
end
