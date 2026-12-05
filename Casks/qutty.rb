cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.23"
  sha256 arm:   "bb13f6803b8f28b159843ca19d0b2c146871c4379e489766790676e17501429b",
         intel: "cc16f90f20fb10b220903f1cfb4e239ffea72ecd149da4df569f2b18a3ce4cc1"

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
