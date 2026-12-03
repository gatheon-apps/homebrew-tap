cask "zapthen" do
  version "0.70.7"
  sha256 "db728168573dac382127bf9208e9e25874d0dd220c11e8360c1b9ece40f2dc70"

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
