cask "safeshot" do
  version "0.2.0"
  sha256 "1f3db0c5f408f44bce6d31770d9dd48b91dd2058926e65715c49fd36d6786007"

  url "https://github.com/yanmfs/SafeShot/releases/download/v#{version}/SafeShot_#{version}_universal.dmg"
  name "SafeShot"
  desc "Hide sensitive data in screenshots before sharing"
  homepage "https://github.com/yanmfs/SafeShot"

  depends_on :macos

  app "SafeShot.app"

  uninstall launchctl: "SafeShot",
            quit:      "io.github.yanmfs.safeshot"

  zap trash: [
    "~/Library/Application Support/io.github.yanmfs.safeshot",
    "~/Library/Caches/io.github.yanmfs.safeshot",
    "~/Library/LaunchAgents/SafeShot.plist",
    "~/Library/WebKit/io.github.yanmfs.safeshot",
  ]
end
