cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.15.1"
  sha256 arm:   "b865910e6333a2ab3c448440f91186e4919dfa79fb6625009748b1071bb3ef27",
         intel: "d83ea6f44dad5c1d57cbe3d13194a25d8e108d7a7d69f2773c429d454da59f26"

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
