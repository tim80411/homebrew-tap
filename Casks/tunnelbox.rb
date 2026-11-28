cask "tunnelbox" do
  version "2.0.1"
  sha256 "8cd08a25e246ede4691e65fbf5693c339fe492c3de53b593cb194d3d42e7cda4"

  url "https://github.com/tim80411/tunnelbox/releases/download/v#{version}/TunnelBox-#{version}-mac-universal.dmg"
  name "TunnelBox"
  desc "Local static website management desktop application"
  homepage "https://github.com/tim80411/tunnelbox"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "TunnelBox.app"

  zap trash: [
    "~/Library/Application Support/TunnelBox",
    "~/Library/Logs/TunnelBox",
    "~/Library/Preferences/com.tunnelbox.app.plist",
    "~/Library/Saved Application State/com.tunnelbox.app.savedState",
  ]
end
