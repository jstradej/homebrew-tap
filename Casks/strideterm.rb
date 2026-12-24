cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.6.3"
  sha256 arm:   "fb20ee3c8e92224f6cc5e069da2f43cf102a3578809edac0121f280b448835f4",
         intel: "c758509cd4d1ba7155918a9c317d0125ed7096ff7fbea3aec324aa6fee12ca78"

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
