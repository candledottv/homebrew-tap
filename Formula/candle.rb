class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.64"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.64/candle-0.13.64-darwin-arm64.tar.gz"
      sha256 "90a221d69c1ecd89133540ad6a6fa807141be794c2a3ec6412c48a96eb95f1aa"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.64/candle-0.13.64-darwin-x64.tar.gz"
      sha256 "db727632365c7ccf84e9878cb196f28f6284a8b558d01e87fe3418c8ca38c769"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.64/candle-0.13.64-linux-arm64.tar.gz"
      sha256 "7ed4ea5b47d5c30181f8bae54f5b700c7e796283b5b570e9882ca3afb4e7bfcf"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.64/candle-0.13.64-linux-x64.tar.gz"
      sha256 "f8ca6efed69702c28ff976ac802cebc4a6ca7862a1a64a23a50b0b171de1b197"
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
