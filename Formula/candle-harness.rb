class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.4"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.4/candle-harness-0.7.4-darwin-arm64.tar.gz"
      sha256 "44a55a3a0b3c561f6b5254e927d63df175d94ba253f21a3a5e2b63c1fda80ef0"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.4/candle-harness-0.7.4-darwin-x64.tar.gz"
      sha256 "2ae47b546bf1bea5fd9c3e9c1aea8611c92c42790423430bbcb0614e12306d2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.4/candle-harness-0.7.4-linux-arm64.tar.gz"
      sha256 "52b4b298b7d907ddf27275cfaee5de8b8f8eb3ccd772938d927e7656aecbe8f6"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.4/candle-harness-0.7.4-linux-x64.tar.gz"
      sha256 "b5f88ddd5dee371b166c9ab1c449a46b29d57c2c386d910ec53cc304342a40bc"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
