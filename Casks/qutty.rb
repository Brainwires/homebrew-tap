cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.4"
  sha256 arm:   "de41f67b64c6bd7d6e1286151627cfc734d51ad38087cd111b66d2621c7e5396",
         intel: "4723e61d342b3e080ec470959578f3c381dfafe8f1684d1725a822a4d6b011df"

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
