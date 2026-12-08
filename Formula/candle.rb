class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.73"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.73/candle-0.13.73-darwin-arm64.tar.gz"
      sha256 "7e20b3906db24b8bff0651d67357cd800da162686774b6e3a7bbe7a78d472dc8"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.73/candle-0.13.73-darwin-x64.tar.gz"
      sha256 "9c2e217a959c635b2f12a72d740a221c62d609fb49708fb35c2bf5d170f73649"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.73/candle-0.13.73-linux-arm64.tar.gz"
      sha256 "3a2c5f140820d0b5790920e7aa4ad0ed274351d241dfb2b845e6216783a10db9"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.73/candle-0.13.73-linux-x64.tar.gz"
      sha256 "6b03eefe8a8571c4ee21419944bc06da0a03c4cfa4a5625ed35a624c6b4f65a8"
    end
  end

  def install
    bin.install "candle"
    # Beside candle in the Cellar, which is where the CLI looks after resolving its own real path.
    bin.install "candle-fido2"
    # The signed Secure Enclave helper (Ember Phase 2 PR F) is in the darwin tarballs only when the
    # release's policy said "signed"; the CLI looks for it in libexec beside bin.
    libexec.install "candle-enclave.app" if File.exist?("candle-enclave.app")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle --version")
    assert_match version.to_s, shell_output("#{bin}/candle-fido2 --version")
  end
end
