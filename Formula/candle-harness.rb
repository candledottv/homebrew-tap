class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.10"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.10/candle-harness-0.7.10-darwin-arm64.tar.gz"
      sha256 "895c96be2e9c510e160216adaaf9e185317ad6945a94bb4318ca0eefd484d900"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.10/candle-harness-0.7.10-darwin-x64.tar.gz"
      sha256 "2c5dd9f170b0617f954459201c652ce4deefc55c1e400c9c91ce1b7029e1cc6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.10/candle-harness-0.7.10-linux-arm64.tar.gz"
      sha256 "6710cc46ebba6d0f29c2727d37b277995f376d645d8dc6f4d785b40ecc5e39af"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.10/candle-harness-0.7.10-linux-x64.tar.gz"
      sha256 "387169795c91fe542f603d7c6a456f4e97bc69551949be6547bc4a17912cee29"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
