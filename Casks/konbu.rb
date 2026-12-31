cask "konbu" do
  version "0.1.3"
  sha256 "e999d337ffcb850f42eb712b271078e8ce9739542ffc37b6a7536057435b6b3b"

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

  binary "#{Dir.home}/Library/Input Methods/Konbu.app/Contents/MacOS/konbu"
  input_method "Konbu.app"

  # macOS starts the new version the next time Konbu is used.
  postflight_steps do
    terminate_process "Input Methods/Konbu.app/Contents/MacOS/konbu$", match: :full
  end

  uninstall signal: ["TERM", "dev.tacogips.inputmethod.konbu"]

  zap trash: "~/Library/Application Support/konbu"

  caveats <<~EOS
    Finish the setup (starts Konbu, downloads the language model, shows the last step):
      konbu setup

    macOS asks once whether to open Konbu; the question can be behind other windows.
    If Konbu is missing from the input menu, remove it with "-" and add it again with "+" under
    System Settings > Keyboard > Text Input > Input Sources > Edit.
    If typing does not work in an app that was open meanwhile, switch to ABC and back, or restart it.
    Remove Konbu from the input sources before you uninstall it.
  EOS
end
