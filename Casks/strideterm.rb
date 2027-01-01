cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.7.3"
  sha256 arm:   "438ece2cd3cd0b48c812a9c2a47613f914e7f5020aab4c18fc0939713321da06",
         intel: "13e05c62fe441c32b435a03f01a34dd65a79d3c71e574a2f938da4fea59fbb5f"

  url "https://github.com/jstradej/strideterm/releases/download/v#{version}/strIDEterm-#{version}-mac-#{arch}.dmg"
  name "strIDEterm"
  desc "Multi-workspace terminal for shells, AI coding agents, Git and Docker"
  homepage "https://github.com/jstradej/strideterm"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "strIDEterm.app"

  zap trash: [
    "~/.strideterm",
    "~/Library/Preferences/com.strideterm.app.plist",
    "~/Library/Saved Application State/com.strideterm.app.savedState",
  ]
end
