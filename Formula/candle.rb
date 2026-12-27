class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.110"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.110/candle-0.13.110-darwin-arm64.tar.gz"
      sha256 "546c8b98d194c0d73edde1795f24e924df45a2b9af70b1d62abd5c72150c6ea5"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.110/candle-0.13.110-darwin-x64.tar.gz"
      sha256 "a65f35508622dbb3bd193e790f3c6bba7bafa6b2af9bf86ef7fbcd426670c698"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.110/candle-0.13.110-linux-arm64.tar.gz"
      sha256 "99d61492808cda2b99b60183d6bb5648173214f4b997b0f4312c0dac19d520c2"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.110/candle-0.13.110-linux-x64.tar.gz"
      sha256 "fe0485c6880a8aa8c376c74bd6a9b35fc369ebc688a7997ce76e747e88342040"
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
