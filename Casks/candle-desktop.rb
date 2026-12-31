cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.21"
  sha256 arm:   "ef580cfa531bf38686091216cd18c8f6f0d8a01aeed8dfb25011e7cd0b3c9f37",
         intel: "f886c1f6561740e3960572276e2bbc2a744922d7589ff6224545a4364d4e99c1"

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
