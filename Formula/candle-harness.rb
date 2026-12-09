class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.6"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.6/candle-harness-0.7.6-darwin-arm64.tar.gz"
      sha256 "72224ac0a31c0abd73d964a4373e358283bfb115ad1707f75c6acd8de624c55e"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.6/candle-harness-0.7.6-darwin-x64.tar.gz"
      sha256 "f761b9739223e1efa002026f60a43633e5929a3a065a38ebeeaa5636641f38c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.6/candle-harness-0.7.6-linux-arm64.tar.gz"
      sha256 "cdd6cee1bbca9e993e336a92a02fb8b910b9a43ef2d5dd9b500b556f49d8a0aa"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.6/candle-harness-0.7.6-linux-x64.tar.gz"
      sha256 "89c4471ae9987d71aa9e3c98eda59e012041dea44a6e90269fa20afb10ad24cb"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
