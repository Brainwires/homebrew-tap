cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.32"
  sha256 arm:   "6cfa08ae57426db326059cce5075543e1a0fdd3d2d80c6c1a83fffda7f549224",
         intel: "eeea73bf28d05fcc8c97ddfafe981e4df7900350b2ca5682e3f737d671de84f9"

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
