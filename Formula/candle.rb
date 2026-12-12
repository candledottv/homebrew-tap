class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.84"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.84/candle-0.13.84-darwin-arm64.tar.gz"
      sha256 "ef723e80f984820d960d94557afb1c4f90f7d92da901372ed814abc05492dba1"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.84/candle-0.13.84-darwin-x64.tar.gz"
      sha256 "827c7e043ba29fcd1eb2a41f4f0dca1d7aa46a95eddb449b098c262699d66d1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.84/candle-0.13.84-linux-arm64.tar.gz"
      sha256 "1a271f291fafc92086069a43f260e70512d07c81601778aa8a89fcf753650bd8"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.84/candle-0.13.84-linux-x64.tar.gz"
      sha256 "934e2cb248d8cf59224d7acdf0e5b640ae21a37e7fdaab320c4d53c373a1c5e5"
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
