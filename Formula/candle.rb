class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.104"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.104/candle-0.13.104-darwin-arm64.tar.gz"
      sha256 "511e8653379248bcb8f7ab4742a6a4c6098be77a7cda8c91310f19c338cd0036"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.104/candle-0.13.104-darwin-x64.tar.gz"
      sha256 "25871f79f956eac88c6c24955b87e2ccd1252f53d42b2ab470cd7761209c9391"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.104/candle-0.13.104-linux-arm64.tar.gz"
      sha256 "c6b6bfce321f80af99e17402c9f5c368b4f151a0d8f994a3cc18803af2f4a399"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.104/candle-0.13.104-linux-x64.tar.gz"
      sha256 "9dff8e1740cb6b9daaea1ef76aff9bcc3ddeb7f47762ee2b9b468e51a70c2b06"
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
