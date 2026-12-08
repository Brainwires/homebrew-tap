cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.34"
  sha256 arm:   "d04ee95ac1876645b29ef631f60aa7298f97acf68e6bc45259b1bf1b86d17c6c",
         intel: "7b073aed3c388ff41764581d69b55dc40b9f857d505979ea2cb1ea3632fb520d"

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
