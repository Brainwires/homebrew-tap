cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.14.0"
  sha256 arm:   "c978c03d59f14e960c90dd5c40e9cef875fff599d9858325b4a541a691448e6c",
         intel: "c65ecbb6d0001a30796fd0af56332cd27696df27ee58602fbcffdcd4a3978791"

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
