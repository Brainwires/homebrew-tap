cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.46"
  sha256 arm:   "1f4404b4566763e58930fe3713aba6a41b4c9df0606bfd4293693e967a5c7910",
         intel: "93b0241e376e7a696f595cfd1213897584f6b111b38f48980a6fcc5fd09089a0"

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
