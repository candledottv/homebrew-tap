class CandleHarness < Formula
  desc "Trading terminal for Candle with your coding agent built in"
  homepage "https://candle.tv"
  version "0.7.5"
  license "MIT"

  on_macos do
    # The darwin binaries require macOS 13 (Ventura) or later. Kept inside on_macos so Homebrew
    # preserves Linux support (Formula#supports_linux? stays true).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.5/candle-harness-0.7.5-darwin-arm64.tar.gz"
      sha256 "a6e3d7f5f97a6f5d9230e54c41dc82666c802e52c7dbf34cecfd7b10f34986fb"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.5/candle-harness-0.7.5-darwin-x64.tar.gz"
      sha256 "8e4b02549c574fc525f21b4a92d7645e3085ab02b8423d94dbbbce5f11e9d310"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/harness/releases/download/v0.7.5/candle-harness-0.7.5-linux-arm64.tar.gz"
      sha256 "26689456144066c3fe05d65f677d1f995fba2d48211e869c37fd632b6c40815c"
    end
    on_intel do
      url "https://github.com/candledottv/harness/releases/download/v0.7.5/candle-harness-0.7.5-linux-x64.tar.gz"
      sha256 "793b1a9e2b638d5c6ec65b69c97919214ac5e9005fb3023301ab6965a4c1e03b"
    end
  end

  def install
    bin.install "candle-harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle-harness --version")
  end
end
