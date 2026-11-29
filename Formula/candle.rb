class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.52"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.52/candle-0.13.52-darwin-arm64.tar.gz"
      sha256 "3d3b85fb6608ac78ba20775cd890f9b3606285cc866b75382f5f7444ffd30f56"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.52/candle-0.13.52-darwin-x64.tar.gz"
      sha256 "1b0ad24150be21c44d9485de549cd92476571347048bebdba17b8c7fc635e595"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.52/candle-0.13.52-linux-arm64.tar.gz"
      sha256 "4cae49f3ac7e31a96ecaf698f919c7df520675c59e98c1e76236c001d2ef89b7"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.52/candle-0.13.52-linux-x64.tar.gz"
      sha256 "1c9bdaa633b6688fa5494919f72f35e6418c85be404f611744748145615b5506"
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
