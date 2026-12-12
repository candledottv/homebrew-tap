class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.85"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.85/candle-0.13.85-darwin-arm64.tar.gz"
      sha256 "616577b07b843f3cd4977624359415b89100ca77ce11d6edbec89b682003931e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.85/candle-0.13.85-darwin-x64.tar.gz"
      sha256 "eebec0e142cc89d0507e6322997b4d07d6e94b1397621ced95847572e46ae7ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.85/candle-0.13.85-linux-arm64.tar.gz"
      sha256 "bff25016a3db7656230a297654eda151976a20dccd24f01a0538cd29a5aa02e1"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.85/candle-0.13.85-linux-x64.tar.gz"
      sha256 "31442808ad80e0c43f7915010615b7680886048937f2860a38de1aa71fbe490e"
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
