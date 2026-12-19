cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.6.1"
  sha256 arm:   "d8e7ba63d4ed863640bb8bcfca98919d1bfcc11fe8f53011e8cbbfe3b8915f40",
         intel: "334f303611990fe12eed9ad677f1ea46f031c9a2c4058029694caa13a5431717"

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
