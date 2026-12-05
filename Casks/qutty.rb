cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.20"
  sha256 arm:   "b8e4de25069e2d7cef510c4ea307996981da940c7c97a47004f72a4eee450ff4",
         intel: "939d2e7e96ca80d2b3ec972a06f9f1357a07072c898d21cfda55ab8dd9468a60"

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
