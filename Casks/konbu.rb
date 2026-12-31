cask "konbu" do
  version "0.1.0"
  sha256 "6a751761e0d611518828e72dc4012ecb6153a0fb491cbe9d10405a894b513452"

  url "https://github.com/tacogips/konbu/releases/download/v#{version}/konbu-#{version}-darwin-arm64.dmg"
  name "Konbu"
  desc "Japanese input method that converts by context with a small local language model"
  homepage "https://github.com/tacogips/konbu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  input_method "Konbu.app"

  # macOS starts the new version the next time Konbu is used.
  postflight_steps do
    terminate_process "Input Methods/Konbu.app/Contents/MacOS/konbu$", match: :full
  end

  uninstall signal: ["TERM", "dev.tacogips.inputmethod.konbu"]

  zap trash: "~/Library/Application Support/konbu"

  caveats <<~EOS
    Add Konbu under System Settings > Keyboard > Text Input > Input Sources > Edit > + > Japanese.
    If it is not listed, run this command, or log out and in once:
      "$HOME/Library/Input Methods/Konbu.app/Contents/MacOS/konbu" --register

    Then choose a language model in Konbu's input menu: 設定… > モデル.
    Remove Konbu from the input sources before you uninstall it.
  EOS
end
