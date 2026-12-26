class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.108"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.108/candle-0.13.108-darwin-arm64.tar.gz"
      sha256 "b63426f9ccee9ff2d109af835be9136ad7a5963566904f0969d5842c56bf48a7"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.108/candle-0.13.108-darwin-x64.tar.gz"
      sha256 "4178b817007ae348ce0c8556973aa05715a7c8114ccd1870fb85ce9b80545ad9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.108/candle-0.13.108-linux-arm64.tar.gz"
      sha256 "6938e5e368a620f29250d03bfc84040ce1a6a78cfde74463c7feaf37a7449b9e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.108/candle-0.13.108-linux-x64.tar.gz"
      sha256 "8ba14c96c8a0b4d50e3b3a80cf6830ba9ba0c97101313cb55ab49257d42c2480"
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
