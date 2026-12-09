cask "zapthen" do
  version "0.70.8"
  sha256 "b4af0d6bd26c350d918712f9f14b79561f7ed32101b465f7ff85f78243d90d74"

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
