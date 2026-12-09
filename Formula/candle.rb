class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.81"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.81/candle-0.13.81-darwin-arm64.tar.gz"
      sha256 "991b519b75bc35113925c4f9c046b3344dbe4802d292cb82852c38cb52d82498"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.81/candle-0.13.81-darwin-x64.tar.gz"
      sha256 "46d942448ee98dcb51dcbd7b04b8599c83e53bfb040ed1b77f87be6f24e951fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.81/candle-0.13.81-linux-arm64.tar.gz"
      sha256 "5966d6f2fba00e4f7e5c43ceb1c51a014dc2f150b7e3b21e3de5b4995fc288d8"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.81/candle-0.13.81-linux-x64.tar.gz"
      sha256 "f9d5a6dbd46dc981439d73518bce3ef0b20d63aeb0189a377443c75265d0abda"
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
