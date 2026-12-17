class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.92"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.92/candle-0.13.92-darwin-arm64.tar.gz"
      sha256 "906af4747fb07e67e571bb41ac4974af44e98043666d7e33cdde08826f96524e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.92/candle-0.13.92-darwin-x64.tar.gz"
      sha256 "3d43c7b358e4dadcbba7084c80a57980a29f6da34fa267b6d377fd15f000b8b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.92/candle-0.13.92-linux-arm64.tar.gz"
      sha256 "96c7cdc659e65899d94cd6c265848c74c54b98473a08617b2adae5dec656aaa9"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.92/candle-0.13.92-linux-x64.tar.gz"
      sha256 "84b10641be32b79d38de7d86c443b78a1250329f76e8f5e5ec3afe734dc5b8ad"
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
