cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.7.2"
  sha256 arm:   "a8e39853827e8f385618f406259a0581f7d538b95a43245cc0d6de7fea76dc52",
         intel: "c1a199005598dbbf6f8e578b20f4db6c81d5d8483d0eb2b090b17da96f68b60d"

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
