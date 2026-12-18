cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.1"
  sha256 arm:   "94f2dc64a58499199f9145f0bdc509bc387263113c01715db74fa268ce8d2cae",
         intel: "cfadbaba62cff26bbbfbdcb923b3071d712b45a601a716b70445dd274912c5d1"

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
