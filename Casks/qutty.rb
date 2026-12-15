cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.49"
  sha256 arm:   "dfa3330531d8811c577bc65c0bc97a20d423eb284cef8bd469d147728f329309",
         intel: "ad3cd66c2ff533e70b022c46c68d74cc4f83c887904a8d18baef7b9409c63ec8"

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
