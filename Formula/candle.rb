class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.62"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.62/candle-0.13.62-darwin-arm64.tar.gz"
      sha256 "8ee4b4dfb093280ea88075fccd063c54957147ec44d0db5b03d2673ba64ab405"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.62/candle-0.13.62-darwin-x64.tar.gz"
      sha256 "6323a8aaf780cb14c2ee61ba04a47543010251400b0972b69883ff0b1418c2d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.62/candle-0.13.62-linux-arm64.tar.gz"
      sha256 "b14784d9eae24973f4b4bfc50e08a99b3ce4c85bbd6c03b33183c35813f00437"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.62/candle-0.13.62-linux-x64.tar.gz"
      sha256 "d918b74f8527025caea4f906c4fc39d9f30f367203d437cee162ab321165afe1"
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
