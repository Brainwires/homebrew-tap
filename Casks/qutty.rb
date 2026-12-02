cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.9"
  sha256 arm:   "fb3c3a5ff746c82962c6a6f4d7bbab976130703ba0a1e28ffff10ea7e5dc32b9",
         intel: "24b46bc91ac85692cee48132ff6f2f2d075dfc84141d7335cc94d1c5a16af674"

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
