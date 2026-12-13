cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.14"
  sha256 arm:   "4ee634f1c9ce08a22175c36a1474134cc735f6bd4a4f7dbee6c7c7f23dc4f118",
         intel: "898c57108b20ea4a309e7ece4164350e559abe561a4bbab998355276fcf29b28"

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
