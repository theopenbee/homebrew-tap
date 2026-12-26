cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.25"
  sha256 arm:   "502d9d78a0a20a14e0eb09264ba13232523a9d2f05308d73153d1484547dd85b",
         intel: "6048cd5cc81a905d0410236f461bcd5b0ffb767c6f2129ef4518e28897520bbe"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.25/openbee-desktop-1.0.25-darwin-#{arch}.zip"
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
