cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.17"
  sha256 arm:   "4f4b4df6a1c5e8220304c28bbd4e3471a7bfdeffb9e2e05c4a59c3b71f4e51f0",
         intel: "5d694c8aff9aeedc5a91dcc5d4ab9921614b809d2688b18acc637709110d5be4"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.17/openbee-desktop-1.0.17-darwin-#{arch}.zip"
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
