cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.1"
  sha256 arm:   "7bb56eb69d5e0a3ac2ed03ec11505a3f7c42e56955a52e93a70851527f1ad965",
         intel: "c405b62bd2a0e85cea59c8295e584c6f48fdfb4e47b8044285d4728e70d4989e"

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
