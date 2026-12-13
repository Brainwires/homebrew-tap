cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.43"
  sha256 arm:   "ac0201351ec45bad211c2d2a670c6ceab62dfc6ad1564c18a95f379318e6e58b",
         intel: "aad31235a641a713e79c0d544df6825c1d1d769158c59da13b8c4ac5a5a80431"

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
