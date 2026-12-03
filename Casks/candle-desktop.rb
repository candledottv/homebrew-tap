cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "df56aef7b2f57fe13dabf886fecf1bb8a9155b65f53321f89041ec43f41525f6",
         intel: "012f66eec875e9d9613b149b97182e7dcdb79793d1764f94fcb59b693269641b"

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
