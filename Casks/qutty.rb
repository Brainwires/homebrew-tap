cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.27"
  sha256 arm:   "96e404aa082f88fbf53319dfc358f84cbfcb913bd611ca74b483d64870cc8ebe",
         intel: "d9a37da78af29b64474725189981689d7cb0112f791c1322aee699518f7d6875"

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
