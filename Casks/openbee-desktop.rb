cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.16"
  sha256 arm:   "f84acf935fdfaeeac2eaf4069fd895d473185bd7f33d6f00efa452d9c95139ac",
         intel: "5e4913096b8c4660e726dc6ae04f24f17ca04f597c269ad6fe3e75ce859c710b"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.16/openbee-desktop-1.0.16-darwin-#{arch}.zip"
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
