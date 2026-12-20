cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.17.0"
  sha256 arm:   "4909e5969c2cecb52aa60c36249c17d0c7a510fc3713684bf7e194f6ae44c683",
         intel: "5669be2b95f35e6f039850b13bd2804be81446b6d901f1e65210be057be331d3"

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
