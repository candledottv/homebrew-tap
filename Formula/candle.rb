class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.98"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.98/candle-0.13.98-darwin-arm64.tar.gz"
      sha256 "56934c8916b89f4fe27b1672582ea9bb427a2ecb564346180741314acec7862b"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.98/candle-0.13.98-darwin-x64.tar.gz"
      sha256 "f846f30d79f6e666ad5dcebe9b3f76b4ac2a98dc368e161bd6819a33496e378b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.98/candle-0.13.98-linux-arm64.tar.gz"
      sha256 "f1cbc5bec4dff8121de82ecc9f1e1f960c06d0676b915d0a621b0a15926a0db1"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.98/candle-0.13.98-linux-x64.tar.gz"
      sha256 "1362eb036c94cfa97a5060f7f1c51e483801b3d7a1d37283160165af2111cddd"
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
