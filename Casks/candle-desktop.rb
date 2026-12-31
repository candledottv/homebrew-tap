cask "candle-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.20"
  sha256 arm:   "ed981612b58847ac78c994ee4e1312c660a3366ce8e3d5878af7fb49a78be81d",
         intel: "a039ad4c69a9719f52f209be7ded278bcc076862d12249b661358f7ca9616110"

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
