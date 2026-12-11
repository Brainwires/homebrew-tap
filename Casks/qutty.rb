cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.38"
  sha256 arm:   "663bacf9560fc3915c159f07947a2dd9868342df58419448c9c5bc28c926d5ee",
         intel: "b0ff4c4158acd768236d2bd94c74e77d8df03c0a3f332cca928cce31f5b99018"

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
