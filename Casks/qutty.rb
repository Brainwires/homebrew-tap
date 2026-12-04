cask "qutty" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.16"
  sha256 arm:   "b6a6cbc640da3b3ca06a63c5209f4397da7615a841029f53bf3dc64806bdaa6d",
         intel: "07584b725eea435777e69b55552b0f32b28675efd235ade46627cb727f4a2480"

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
