cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.8"
  sha256 arm:   "7d08c761c95bea449f7d65b1e58b6d113ae069c73090fdfb942359ba09d75349",
         intel: "b7aa3778a783be44060344be11f523675aaaf0b870c96f255c6031d7ef4113c2"

  url "https://github.com/candledottv/candle-desktop/releases/download/v#{version}/candle_#{version}_#{arch}.dmg",
      verified: "github.com/candledottv/candle-desktop/"
  name "Candle"
  desc "Minimal dark glass desktop workspace for Candle Harness"
  homepage "https://candle.tv"

  livecheck do
    url :url
    strategy :github_latest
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
