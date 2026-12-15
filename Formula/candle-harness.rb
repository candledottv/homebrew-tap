class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.9"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.9/candle-harness-0.7.9-darwin-arm64.tar.gz"
      sha256 "5f44c974f284f98dbf962a84a53adb82263644deec6a04d5e68cb0ae7543556b"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.9/candle-harness-0.7.9-darwin-x64.tar.gz"
      sha256 "16afaf24654f4332fd77b879ef1a2c6962e7705911720fd1000b76c8cdd18c5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.9/candle-harness-0.7.9-linux-arm64.tar.gz"
      sha256 "a7d40c8d3ba1988cbb937c386c257d61d9582d3091f860f9d21a7c6ce92e97cf"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.9/candle-harness-0.7.9-linux-x64.tar.gz"
      sha256 "32a9a9819e44ec63580380a672aa6d4becd863592db65b0a1d9ee1d839e29241"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
