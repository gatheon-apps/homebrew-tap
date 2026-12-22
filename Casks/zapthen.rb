cask "zapthen" do
  version "0.70.11"
  sha256 "0671d156e3f816e72d99eeb01ef41b34fa1ac0ce87fd0a78ede089b157f70ed1"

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
