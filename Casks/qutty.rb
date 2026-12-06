cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.26"
  sha256 arm:   "333d9e7938f70131f8b37f03f6f595ac72e4430806fbdf0bfb8210f2654d3925",
         intel: "6bf997938beef9cb5b4924517bf8871492f9d2ad6f3a683e225263a5f4f081e6"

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
