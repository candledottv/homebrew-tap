class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.63"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.63/candle-0.13.63-darwin-arm64.tar.gz"
      sha256 "ddf67614e7a613593245fc89942b0dedde066c770708bbd2f4dfcba076689997"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.63/candle-0.13.63-darwin-x64.tar.gz"
      sha256 "dc38f4603fc17b0443ce3b4076a78d9583cbc44bc18d6a53db09a9b1d2c25b48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.63/candle-0.13.63-linux-arm64.tar.gz"
      sha256 "c1d22f0f13fb8742d5c8a070f3e2c47fd1f2edc61ecd381fa167feff545e2d12"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.63/candle-0.13.63-linux-x64.tar.gz"
      sha256 "4a871095d84d9fc3037125329af517dee4ff3684acb65476793655225cc38832"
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
