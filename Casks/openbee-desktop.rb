cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.24"
  sha256 arm:   "c33dfdf2a34508d99c99a4f8bd0d3809c3e4397764b643118d36d09c6f8dac2c",
         intel: "3c8d131d969363ea9f193d43edaee49297f0a12f2f9dfec6400e01317218be54"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.24/openbee-desktop-1.0.24-darwin-#{arch}.zip"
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
