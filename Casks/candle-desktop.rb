cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "6b21d2ec364ece9908fa5ea4d173a99f3411c7379e084dcedca71cff2398b623",
         intel: "80dcf3e1deaf521ee6a1e1f12c5c4480bc045285578d2f9c00912d963ecb1a9c"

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
