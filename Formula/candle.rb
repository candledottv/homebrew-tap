class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.91"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.91/candle-0.13.91-darwin-arm64.tar.gz"
      sha256 "179a38ba352fc3091cf3c7eee74dd0033290d2af5b5b093488f7284d0e4e075f"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.91/candle-0.13.91-darwin-x64.tar.gz"
      sha256 "55ac528e35cc5f37aabc472d02e3f34eff5b67d556ef9b559db7babda3150f8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.91/candle-0.13.91-linux-arm64.tar.gz"
      sha256 "4c8cd1a6b9e4b57c60c72412d2e7fb6f06f8e07c193f01fb638530771b822d91"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.91/candle-0.13.91-linux-x64.tar.gz"
      sha256 "d4f7c11984419f06f7702bc7106aec02d63cf8a3cc5e5b0254d53f2d8547a872"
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
