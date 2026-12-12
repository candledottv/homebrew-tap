class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.8"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.8/candle-harness-0.7.8-darwin-arm64.tar.gz"
      sha256 "27094df9f1d5b7f2aec31bed4ad5470a9a185bcb179e4e5b5a48898d91357ad5"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.8/candle-harness-0.7.8-darwin-x64.tar.gz"
      sha256 "6480b00281189dcf331b2ac3ca939e91229d6d5b3813d92c2df9d5b3c1ba16c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.8/candle-harness-0.7.8-linux-arm64.tar.gz"
      sha256 "b07ce898268624e14ddf4c13a31a9b60f7ad0a5f44d6cba4eabd6949e17c58c1"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.8/candle-harness-0.7.8-linux-x64.tar.gz"
      sha256 "10143240af322ad5801c34f5ecd6fb4339444ed45b8e992c2bde29bb7cedf9c6"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
