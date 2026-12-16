cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.0"
  sha256 arm:   "8718ba4ef099f64e77f4057dd0ac0a416ec521e0e59e3e3643b9963a0d5543b5",
         intel: "b1e5796d0d84c7b472896843a2a0574fa6db5bdedac372f6753a1f538787f086"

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
