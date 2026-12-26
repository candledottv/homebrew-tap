class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.109"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.109/candle-0.13.109-darwin-arm64.tar.gz"
      sha256 "784dc02b80b6c8d0de15a6e325b3a4ea70809bfe365c555792dfa0f1be15def1"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.109/candle-0.13.109-darwin-x64.tar.gz"
      sha256 "7ff2c03d8c891c36bbb3f3d7701b8b88338f080ef1fd4af504bac5214489c5fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.109/candle-0.13.109-linux-arm64.tar.gz"
      sha256 "b5d8f1479c8c55a6c74c33ba8a68780ec3750dfb7ad3f351992add8cffa2e0fe"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.109/candle-0.13.109-linux-x64.tar.gz"
      sha256 "97088f3078b08740ffb51239632edbf3d6388341083d1d71be5fa8c363d342bd"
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
