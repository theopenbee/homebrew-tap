cask "openbee-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.22"
  sha256 arm:   "86964e87c56c34ca99a051970011c7ebc37ffddc64c8acd018e79347ce6a3d60",
         intel: "e00fc5554b9610c43f7f091c8e9401b6f27940b09ab351ab54cfa362858645d4"

  url "https://github.com/theopenbee/openbee/releases/download/v1.0.22/openbee-desktop-1.0.22-darwin-#{arch}.zip"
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
