# Homebrew cask for DUE. Install: brew tap joe-433/due && brew trust joe-433/due && brew install --cask due
# The release script in the (private) source repository rewrites version and sha256 on every release.
cask "due" do
  version "1.13.0"
  sha256 "a313dcc4cb9b80c7458362af2f38fb46e6e75fe7f7e139258865fae893b26671"

  url "https://github.com/Joe-433/homebrew-due/releases/download/v#{version}/Apollo-Live-#{version}.dmg"
  name "Apollo Live"
  desc "Sends what a customer just asked on a call to Apollo with one press"
  homepage "https://github.com/Joe-433/homebrew-due"

  # DUE updates itself from GitHub Releases (a pop-up offers each new version).
  auto_updates true
  depends_on macos: :tahoe

  app "Apollo Live.app"

  uninstall quit: "io.github.joe-433.due"

  zap trash: [
    "~/Library/Preferences/io.github.joe-433.due.plist",
    "~/Library/Caches/DUE",
    "~/Library/Logs/DUE.log",
  ]

  caveats <<~EOS
    Open DUE from Applications. Its setup window walks you through the Apollo API key and the
    microphone and system-audio permissions. If macOS says DUE can't be opened, go to
    System Settings > Privacy & Security and click "Open Anyway" (once).
  EOS
end
