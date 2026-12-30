cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.7.1"
  sha256 arm:   "8c12b65cc2c9f5e1ef4e8e6f79f4fc2dab5083f57425f1a0dcef51a02b715a7b",
         intel: "db4b31f6e206502dbfefb088bc772cef6b42d4382e73dfbbe4c8a4441e49a0d8"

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
