cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.16.0"
  sha256 arm:   "02a09f34daf34c80c3e847cacc2dc45b92f61e42568a4600251744e2410290f9",
         intel: "4e9d397807f0f59e95df131e05c266be90ecb0fe491db6d52dcd5701cbbd0807"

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
