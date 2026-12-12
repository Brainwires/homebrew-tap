cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.40"
  sha256 arm:   "94dc0f740fdd6302a36573f0ceec1f8987c6cb717add1bb1019a553622ddf863",
         intel: "3dfccd14ea9ddf165dc75814fe7afc1c3b24ee8a5c768eb214b5e209daffdea2"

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
