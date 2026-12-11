class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.7"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.7/candle-harness-0.7.7-darwin-arm64.tar.gz"
      sha256 "f8774dfc57bfe51cb206c7a386f3d6c8104ea31706baada73de9fb53ba3a7d5a"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.7/candle-harness-0.7.7-darwin-x64.tar.gz"
      sha256 "90b7eb6cf4ea23f654aa1a0fe52af0b12ca95527194f0a7387cd8385585c0e70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.7/candle-harness-0.7.7-linux-arm64.tar.gz"
      sha256 "e6d72644ecc298fbef759dbda0655d4f3729c899b83b41c793e763d15a14100a"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.7/candle-harness-0.7.7-linux-x64.tar.gz"
      sha256 "be0bdfc147168b159f7c4174dc3b89b25631e61937a618f10a5d0b196ee3b894"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
