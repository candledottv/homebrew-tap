class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.90"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.90/candle-0.13.90-darwin-arm64.tar.gz"
      sha256 "fc50bf8185ba4c59884315cbfa37d8c416a5251c43e275230e45ee8df4523793"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.90/candle-0.13.90-darwin-x64.tar.gz"
      sha256 "864a12737ea2b0f07545742b3949dd2c2698bce58900b096abb6c49c8e93b03f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.90/candle-0.13.90-linux-arm64.tar.gz"
      sha256 "642c425e876ce658947c0626a6a700e91da32be99816141ff97484a28cac6834"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.90/candle-0.13.90-linux-x64.tar.gz"
      sha256 "0aa4756429269330518a6d44078ee86c7caaeacda7fd8eec64cc3104b4b933a3"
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
