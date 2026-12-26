cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.7.0"
  sha256 arm:   "38556637c5e5e2ea5bcc90d51ffc7d5899f1360f8fcc2a6412f7d20ab7216933",
         intel: "67e98fe780e4fb53ae2ac7e8a432bdb78718fcaf6a87cafacd85ceceab54e971"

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
