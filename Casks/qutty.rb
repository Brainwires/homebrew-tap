cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.37"
  sha256 arm:   "34d6a227267ce41fe5d1408b339a75ca374fc2542c45572f3c7eaf22220adcb6",
         intel: "59e0ad2bb7fe20af19717ee853b829c836d6bf4815676d83880aa5ed6402be7e"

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
