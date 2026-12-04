cask "strideterm" do
  arch arm: "arm64", intel: "x64"

  version "3.4.10"
  sha256 arm:   "6077bb51c588abd8d857cb7c5bf4a6b9490c14f0297212a2c59a78e239c09bd0",
         intel: "a37b7c98a87a153b10de8d8769ecacc0cddb01dd136c3a2255db9486b9da96da"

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
