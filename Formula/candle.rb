class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.82"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.82/candle-0.13.82-darwin-arm64.tar.gz"
      sha256 "36a16f0367a559228c3be61c81580eed0215497cc344e9bc8ff0630c4636b371"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.82/candle-0.13.82-darwin-x64.tar.gz"
      sha256 "668745beea800acc65215d3fa6ed9124fb10978d9ac64b3bdb6a35c0c0c589ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.82/candle-0.13.82-linux-arm64.tar.gz"
      sha256 "d7639332d4b961233b71e1c8afff6f494c3e4dbc365e7626a6053088572672a1"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.82/candle-0.13.82-linux-x64.tar.gz"
      sha256 "608ef3d470f2a54be1a1051fe94f8ae6c7b412df5dd9614cc7250fac19da16ac"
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
