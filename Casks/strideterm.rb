cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.6.0"
  sha256 arm:   "4db65557753bc91df754ae433e87afc846401e03239289a287abd1261b118b87",
         intel: "f032cb4f2dee7b2219d92c382d83799d822f08d826398c6599ca56a025352004"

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
