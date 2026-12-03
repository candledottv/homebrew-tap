cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "547d3db3ce547ed750b71c5c5d051033fac500830fb64563a9b5ac6ba29f00ab",
         intel: "994f2609d81e146837c5792494f71d3904ee9777a07bd9eef5cb91e9e9c3cdb8"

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
