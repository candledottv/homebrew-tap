class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.96"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.96/candle-0.13.96-darwin-arm64.tar.gz"
      sha256 "a552f448f48bd5cec95ccf94f25827b6e5df9ec66925d7f4bf101effb9789a0d"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.96/candle-0.13.96-darwin-x64.tar.gz"
      sha256 "18c4c70c34e553fc08de4a1d81ce19b259382893ef53ca77e076f71635ccd9de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.96/candle-0.13.96-linux-arm64.tar.gz"
      sha256 "cf8196d9b18d3be8e2692658e33e5f4c660fe7e168e55664897bb9cca92ebfda"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.96/candle-0.13.96-linux-x64.tar.gz"
      sha256 "7f18cc69d691a555ea9cf6be438eaf42589afb86d5e70539c9857880439a4ad6"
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
