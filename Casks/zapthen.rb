cask "zapthen" do
  version "0.71.0"
  sha256 "db6a0093ee852f21ebd93a35573d522bf4a42386149e2c6a25b6b5c6e5bf68ae"

  url "https://github.com/depthsky2016/zapthen/releases/download/v#{version}/Zapthen-#{version}.dmg",
      verified: "github.com/depthsky2016/zapthen/"
  name "Zapthen"
  desc "Menu bar toolkit: selection actions, clipboard history, launcher and more"
  homepage "https://zapthen.com/"

  livecheck do
    url "https://dl.zapthen.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Zapthen.app"

  zap trash: [
    "~/Library/Application Support/Zapthen",
    "~/Library/Caches/com.gatheon.zapthen",
    "~/Library/Preferences/com.gatheon.zapthen.plist",
  ]
end
