cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.12"
  sha256 arm:   "63bc797d7e1c704010a47db5db70b883229ab9f8786580f23395c3a590afbb15",
         intel: "622a0b7a0f600c03c29839b0589d2f7152d94e8617820795147b38a137a61cab"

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
