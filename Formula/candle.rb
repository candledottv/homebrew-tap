class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.71"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.71/candle-0.13.71-darwin-arm64.tar.gz"
      sha256 "d3d5fa6f215e9fa17eaa32ebccdcc46f314e2c1ba23d18adbe9841102c6f4a20"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.71/candle-0.13.71-darwin-x64.tar.gz"
      sha256 "4a8c26c874f859cbfae0c573188ecbb98a4717f8155e28352b20e352c8e45cba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.71/candle-0.13.71-linux-arm64.tar.gz"
      sha256 "35e295b56e6dcb97c3b56726f12752f7d723e2467cf32e4e5ee53b39d4d20a84"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.71/candle-0.13.71-linux-x64.tar.gz"
      sha256 "4976e94580f297dbd96aee174ba48b0be267f5e5ac390c76810eb9e8df7e2ed1"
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
