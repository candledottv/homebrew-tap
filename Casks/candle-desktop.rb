cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.18"
  sha256 arm:   "ef93fa78ebfe33fcfcc0093e5ec62e07cd80dde6ee3ba57245412109c103cd40",
         intel: "4a42f424e406a2d708a3ce9c5890c1f14083589549a13632a9b66a2798dc7cdc"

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
