cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.13"
  sha256 arm:   "89239677f3d5551192649eebb1aafc745a69ece02df0a56312db2af055118dc0",
         intel: "fa766cb0c0c82a1b27c0c7821efbadaed17ac4727d7eade36f723d416abcc8ab"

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
