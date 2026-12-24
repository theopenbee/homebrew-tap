cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.23"
  sha256 arm:   "fb091dd92ac850635b4dfc88a052fcf5a93fda401ddd24ca15bdf27ae1e5cc1d",
         intel: "a1461281832e56fd7db24f2c06a5e1e78568d8e28cbad2e6014346ed367dfd27"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.23/openbee-desktop-1.0.23-darwin-#{arch}.zip"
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
