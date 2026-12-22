cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.18"
  sha256 arm:   "a472924a139fcdf8d9d817712272ba6827dacb1f37c1603fa94c39115b70e3d8",
         intel: "710b35640ef76b3511e177bc03f46596080d0fbec8c26672e729ff6705883a83"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.18/openbee-desktop-1.0.18-darwin-#{arch}.zip"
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
