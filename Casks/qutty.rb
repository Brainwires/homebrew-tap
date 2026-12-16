cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.50"
  sha256 arm:   "cffe42a4338fd283fd83299b77800b9d68e10cd588aa192a999c7195f0f739bf",
         intel: "9ac636b1593b88350671824d45edc597c3745aff03d7b0b0e22ac250e42ea9a4"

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
