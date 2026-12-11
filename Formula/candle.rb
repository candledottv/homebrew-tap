class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.83"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.83/candle-0.13.83-darwin-arm64.tar.gz"
      sha256 "893e7dd276acd008a7ebb20e71b1bb8041fe62519526491003897ef6b80ff40e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.83/candle-0.13.83-darwin-x64.tar.gz"
      sha256 "9f639a8aeb21ac84d6d1686b37b1e3307da0334b807b485fa8a83df07acb868d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.83/candle-0.13.83-linux-arm64.tar.gz"
      sha256 "3a66b66053296ee238f2705c8ed791da63bc603413aaca4c8bf9efff3f083372"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.83/candle-0.13.83-linux-x64.tar.gz"
      sha256 "037801a17dd21bfbdb8f4f75b6c22d16f9e30fc094d7992f204263c268585ef7"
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
