cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.20"
  sha256 arm:   "c6d50a015904646f52fe4eef7748220f582589bbae6cfc6302acd3ae8f5db7ac",
         intel: "5aa2207521f7bb2f13e9771628d096075b805fbf4bb5b3b263cca0d06f96880d"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.20/openbee-desktop-1.0.20-darwin-#{arch}.zip"
  name "OpenBee"
  desc "Desktop app with the OpenBee server built in"
  homepage "https://github.com/theopenbee/openbee"

  livecheck do
    skip "Auto-generated on release."
  end

  auto_updates true
  depends_on :macos

  app "OpenBee.app"

  zap trash: [
    "~/Library/Application Support/OpenBee",
    "~/Library/Caches/OpenBee",
    "~/Library/Logs/OpenBee",
  ]
end
