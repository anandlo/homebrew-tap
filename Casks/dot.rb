# Dot is self-signed and not notarized. On first launch, open it from
# System Settings > Privacy & Security > Open Anyway. See https://github.com/anandlo/dot#install
cask "dot" do
  version "0.1.0-beta"
  sha256 "e85af0228a20fe9b677967ab4a9f8dba152d44ec6dbd885e1e75fce4a1654c8c"

  url "https://github.com/anandlo/dot/releases/download/v#{version}/Dot-#{version}-arm64.dmg"
  name "Dot"
  desc "Speech-to-text dictation at the cursor in any app"
  homepage "https://dot.anandlo.com/"

  livecheck do
    url :url
    strategy :git
    regex(/^v?(\d+(?:\.\d+)+(?:-beta)?)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dot.app"

  zap trash: [
    "~/Library/Application Support/Dot",
    "~/Library/Caches/com.anandlo.dot",
    "~/Library/LaunchAgents/com.anandlo.dot.plist",
    "~/Library/Logs/Dot",
    "~/Library/Preferences/com.anandlo.dot.plist",
    "~/Library/Saved Application State/com.anandlo.dot.savedState",
  ]
end
