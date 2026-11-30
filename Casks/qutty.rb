cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.6"
  sha256 arm:   "0a79acdaf8d44ab48e196e3a2fc2dd9d9a867a3570111895dc8795d1406fc178",
         intel: "130068db5989664b144ca459ae8ca1fd193be37919f60de9709a58c5197bd0cd"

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
