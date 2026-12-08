class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.76"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.76/candle-0.13.76-darwin-arm64.tar.gz"
      sha256 "1c0701bd80bb077fd14f497d22be96c8bf07af9234937f238995f7999f498904"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.76/candle-0.13.76-darwin-x64.tar.gz"
      sha256 "1c76d5d374da3842066389e594c6ae53daaf96373a2984bc7639c4a637ba5c52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.76/candle-0.13.76-linux-arm64.tar.gz"
      sha256 "faeb2c8f5548c3794f68ad97164d67f18ea829692884af0a09a316d02e4eb5fe"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.76/candle-0.13.76-linux-x64.tar.gz"
      sha256 "3e481003a81fba29391e26f9adf665854f0df7abacf45ee17ca5ecf086c4d58e"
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
