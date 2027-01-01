class Kinko < Formula
  desc "Local encrypted environment-variable manager"
  homepage "https://github.com/tacogips/kinko"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/tacogips/kinko/releases/download/v0.2.0/kinko-0.2.0-darwin-arm64.tar.gz"
      sha256 "04c7e28a04c31b6884cc8abe02df1fdeda6b9e11d964365e57b854c8adae4ec0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tacogips/kinko/releases/download/v0.2.0/kinko-0.2.0-linux-arm64.tar.gz"
      sha256 "30db621c8ef2488cf55f2fc3af7a47cf78b4def4226780fdeb51678bd2b21c2f"
    else
      url "https://github.com/tacogips/kinko/releases/download/v0.2.0/kinko-0.2.0-linux-x64.tar.gz"
      sha256 "6857ecb7964dc8494e5db57372592731a8762362bfe9b4f49201bef92ea9ff38"
    end
  end

  def install
    bin.install "bin/kinko"
    libexec.install "libexec/kinko-iroh"
    prefix.install "THIRD_PARTY_LICENSES", "RUST_LIBRARY_LICENSES.html"
  end

  test do
    assert_predicate libexec/"kinko-iroh", :executable?
    ENV["KINKO_DATA_DIR"] = (testpath/"data").to_s
    ENV["KINKO_CONFIG"] = (testpath/"bootstrap.toml").to_s
    assert_equal "0.2.0\n", shell_output("#{bin}/kinko --kinko-dir data --config bootstrap.toml version")
  end
end
