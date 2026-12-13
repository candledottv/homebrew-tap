cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.13"
  sha256 arm:   "008106f5a3b5269abe07dcd17b1cbbb46b274bb551175c71a521e55f6efaa6db",
         intel: "d41b20c6470f2af9cd2231b8ea2c9f8d66cc3a0520be81268015ce7ccebf3408"

  url "https://pkg.candle.tv/desktop/v#{version}/candle_#{version}_#{arch}.dmg",
      verified: "pkg.candle.tv/desktop/"
  name "Candle"
  desc "Minimal dark glass desktop workspace for Candle Harness"
  homepage "https://candle.tv"

  livecheck do
    url "https://pkg.candle.tv/desktop/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "candle.app"

  zap trash: [
    "~/Library/Application Support/tv.candle.desktop",
    "~/Library/Caches/tv.candle.desktop",
    "~/Library/Preferences/tv.candle.desktop.plist",
    "~/Library/Saved Application State/tv.candle.desktop.savedState",
    "~/Library/WebKit/tv.candle.desktop",
  ]
end
