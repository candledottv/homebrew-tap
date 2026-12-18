class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.97"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.97/candle-0.13.97-darwin-arm64.tar.gz"
      sha256 "80fe50e024def8f4380925a9235ff6babf129d1b5ef7922e6a3618fcf6e28bdb"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.97/candle-0.13.97-darwin-x64.tar.gz"
      sha256 "991f8151221453ff0ca5f27d44bab27dbe806041e300e73c564fb625c21f9948"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.97/candle-0.13.97-linux-arm64.tar.gz"
      sha256 "47ec34a64c8e627e5be3991c33fbfa115600a59136d78c7efaac7e56a5542dc2"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.97/candle-0.13.97-linux-x64.tar.gz"
      sha256 "a53d0ca276c32c30d856184ecea7ce726ca3b517b99930e4b685b7dfa8dd95f4"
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
