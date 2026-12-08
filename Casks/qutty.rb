cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.35"
  sha256 arm:   "9cc47ebd345f8f4c428f826135460e1549f22e841e843ff168fa6947917c614d",
         intel: "c3887f0604b6fecf9fbbb7eb1725984f65fb579a63f2ad34d5575bfa156f2c56"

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
