class Ign < Formula
  desc "Template-based code generation CLI tool"
  homepage "https://github.com/tacogips/ign"
  version "0.1.26"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tacogips/ign/releases/download/v0.1.26/ign-0.1.26-darwin-arm64.tar.gz"
      sha256 "48c4f30f89c891ba67a9e769b14ad044d983a84bfa29f89b2419fa0468a7dea9"
    else
      url "https://github.com/tacogips/ign/releases/download/v0.1.26/ign-0.1.26-darwin-x64.tar.gz"
      sha256 "e578aeaea39f3d8509f6b1540a505bc00275b04fb1bdadff087236f11f164320"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tacogips/ign/releases/download/v0.1.26/ign-0.1.26-linux-arm64.tar.gz"
      sha256 "72db8e06ec654d70ac60dfa69341466d2444a430fee9ed787847e9e220b918b2"
    else
      url "https://github.com/tacogips/ign/releases/download/v0.1.26/ign-0.1.26-linux-x64.tar.gz"
      sha256 "45528ee9475a48a0fd775b8c2432ed71856f59e414e47f6a24c33f6302f4a268"
    end
  end

  def install
    bin.install "bin/ign"
  end

  test do
    assert_path_exists bin/"ign"
    assert_predicate bin/"ign", :executable?
  end
end
