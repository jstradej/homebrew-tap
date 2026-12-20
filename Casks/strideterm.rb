cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.6.2"
  sha256 arm:   "ced449c55897184f7c5214ec69e00abc4b79393c90a13c8219d7fbc7daf63050",
         intel: "7762ff512ea95f2326b08d99203d4ee1508f045fcfd76e70433def563434ccf5"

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
