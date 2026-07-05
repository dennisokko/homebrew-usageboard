cask "usageboard" do
  version "0.0.1"
  sha256 "77d902b3fe7771f8585ec9ff2dc03a39f8b5df292879e6b62abd00f3c94fb887"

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
