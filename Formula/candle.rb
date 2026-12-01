class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.54"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.54/candle-0.13.54-darwin-arm64.tar.gz"
      sha256 "63bafbec655aa511ab6a443aa99f76a0a66cc53a350c12b2ef912f50d0b1d082"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.54/candle-0.13.54-darwin-x64.tar.gz"
      sha256 "e587e658f5ab05524e89e97375051f187c5984e8122286b6c38415ef1a5b4cc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.54/candle-0.13.54-linux-arm64.tar.gz"
      sha256 "6b5af4bfab24430c7cdb9f58f1daf43d6428f172f5d4d7907cffe096ae79d5ba"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.54/candle-0.13.54-linux-x64.tar.gz"
      sha256 "4ced9d9b1f5a64e68517414afccbf3e0a5e5438bae2ea72b0317ad2a9356f553"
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
