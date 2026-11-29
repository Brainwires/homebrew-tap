cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.5"
  sha256 arm:   "3d6e757fd06ea72e6b8e5b111973a23fb89016cf2a65e9908233a153af998569",
         intel: "fa23c2526060e86a296821c7c2ac31d15e9dbce6cf839af6be113ea7b70dedcb"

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
