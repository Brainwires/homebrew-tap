cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "876e1f10b3ad17b4dabbf1e5f7605afba137cac91baed3b611a76c458309d4cc",
         intel: "7241b62bdd4284282e17b49199e31652dd6b28cd90fce2645b426b1ed4e5191f"

  url "https://github.com/Brainwires/qutty/releases/download/v#{version}/Qutty-#{version}-#{arch}.dmg"
  name "Qutty"
  desc "Tiling terminal emulator"
  homepage "https://github.com/Brainwires/qutty"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Qutty.app"

  zap trash: [
    "~/Library/Application Support/org.qutty.Qutty",
    "~/Library/WebKit/org.qutty.Qutty",
  ]
end
