class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.3"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.3/candle-harness-0.7.3-darwin-arm64.tar.gz"
      sha256 "a002e52713c15e8a5231a87a48874a7cd818009e77f7221970a0aa4798c74521"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.3/candle-harness-0.7.3-darwin-x64.tar.gz"
      sha256 "a2e07da1f6719d826427a2e5717eaf6fab0fd0b02f24419ea67b495fa4e6f420"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.3/candle-harness-0.7.3-linux-arm64.tar.gz"
      sha256 "afa331abb0ba94a3cdd6ea234f04dbcde3542b3470935ce94c171a808e1faec2"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.3/candle-harness-0.7.3-linux-x64.tar.gz"
      sha256 "94b2f067132a5c6317221a44541c5a7ce1b0c02122ad2ab34eb9bc406f471c25"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
