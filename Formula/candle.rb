class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.79"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.79/candle-0.13.79-darwin-arm64.tar.gz"
      sha256 "80f8d4a8b2a834297193c6fa8e7692b0942f4665a96c975c7b909c84f33f163a"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.79/candle-0.13.79-darwin-x64.tar.gz"
      sha256 "a1401c7bf64323e6f2ebfeabce69204905766b1675316f9217b2e679d5753eb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.79/candle-0.13.79-linux-arm64.tar.gz"
      sha256 "cfa342fdde3b09afc2f5699d5defb0a886094ffa1f5e89a46e82c8678870e22c"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.79/candle-0.13.79-linux-x64.tar.gz"
      sha256 "9c7c3022928f5fa35912613df9645304314a0ad3cb93a8eb45c6bc96e6c02d3c"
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
