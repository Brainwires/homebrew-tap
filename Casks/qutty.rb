cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.24"
  sha256 arm:   "ab76a13c539f93c775e685138cc8c9e316e915851a5b190de77fdbde4b8cff46",
         intel: "f4e338a5a18fb1d4bd4bc927fc8a7c1e61c6864dd52c3927b50d5b88f5fb6f42"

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
