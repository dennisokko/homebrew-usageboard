cask "usageboard" do
  version "0.1.20"
  sha256 ""

  url "https://github.com/dennisokko/UsageBoard/releases/download/v#{version}/UsageBoard-#{version}.zip"
  name "UsageBoard"
  desc "macOS menu bar app for aggregating API usage quotas"
  homepage "https://github.com/dennisokko/UsageBoard"

  auto_updates true

  app "UsageBoard.app"

  zap trash: [
    "~/Library/Application Support/UsageBoard",
    "~/Library/Preferences/com.usageboard.plist",
    "~/Library/Caches/com.usageboard",
  ]
end
