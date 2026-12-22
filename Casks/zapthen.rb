cask "zapthen" do
  version "0.70.10"
  sha256 "ddea93147fb5026426cdc1ab021fca0705cbb8a7539d88640c91db40e639f09f"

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
