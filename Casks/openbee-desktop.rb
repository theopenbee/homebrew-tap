cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.15"
  sha256 arm:   "246c0bdff47e7e633e090c01235a4f2c13d4ddf5b6987c24eed1b78e211ee041",
         intel: "19e2bc03c18edf3fc595b68f1a860d7725b5f5e9970edec8ddf6089b5cdfb6df"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.15/openbee-desktop-1.0.15-darwin-#{arch}.zip"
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
