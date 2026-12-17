class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.93"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.93/candle-0.13.93-darwin-arm64.tar.gz"
      sha256 "1c3b1c057794a35bd11bcc9300802c50acf655d65a295489ff756a7804e7e68d"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.93/candle-0.13.93-darwin-x64.tar.gz"
      sha256 "8c7eb5e4319f09ee22f9fb331d3e894b44162039c61c026f946b0cfdcd0b5c53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.93/candle-0.13.93-linux-arm64.tar.gz"
      sha256 "09515a1015fd084dfa5e80b6ddc6128afc85d1f180c7b4eaaa889e79bb2de776"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.93/candle-0.13.93-linux-x64.tar.gz"
      sha256 "084d1f09b1331254d60977e51378a0ee28684b7a3f4f02b1ac61b30048f9b34b"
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
