cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.5.0"
  sha256 arm:   "646243165ae2e441e41d567b60ec8b03dd5fb6cfcb0b73133201275fd5de498e",
         intel: "b8ed017e98408c23b323bdda22785ac569b058685086930ee22aee9a99b19b15"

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
