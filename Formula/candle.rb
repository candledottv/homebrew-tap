class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.72"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.72/candle-0.13.72-darwin-arm64.tar.gz"
      sha256 "d7e55fa40b9694ed5ce22801d870b9d7a0e05cbd318e47a2122d665be4b218cf"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.72/candle-0.13.72-darwin-x64.tar.gz"
      sha256 "99e09bcfcae7ed34860c7102cee4b1eba07bbdc8dbbff3f6be548d43ed2a8374"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.72/candle-0.13.72-linux-arm64.tar.gz"
      sha256 "c03349265ce4d61ccd9c2e078967b7d30a41828ec6431b51e41913bd8b6f0ae7"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.72/candle-0.13.72-linux-x64.tar.gz"
      sha256 "59d4a7573612d61b185adecb607ec76d7b7bf96d0529679d59e0b8223a396328"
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
