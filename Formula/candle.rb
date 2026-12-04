class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.70"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.70/candle-0.13.70-darwin-arm64.tar.gz"
      sha256 "19386f939e68a15d7515a2d250de1c91f9f090fb5969805c60f4539667e9a35e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.70/candle-0.13.70-darwin-x64.tar.gz"
      sha256 "26bb05659eb692c55916a3bb16aa85f3aa15c5da6d0496664d15b3980400e366"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.70/candle-0.13.70-linux-arm64.tar.gz"
      sha256 "34bab0980014b8270e4249b4fca755e0514bf031e0e0760fdba7c7044ae34584"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.70/candle-0.13.70-linux-x64.tar.gz"
      sha256 "fc0275cb66361df7396ff6ea43636a0cceaf9d5433bb9de7a52a9410ba3b6699"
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
