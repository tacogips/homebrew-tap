cask "riela" do
  arch arm: "darwin-arm64"

  version "0.3.14"
  sha256 "f7009d3aee232bee90bf94c9b7930da6fdfd150942935c248b186f4f776f2d94"

  url "https://github.com/tacogips/riela/releases/download/v0.3.14/riela-#{version}-#{arch}.dmg"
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
