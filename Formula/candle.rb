class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.68"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.68/candle-0.13.68-darwin-arm64.tar.gz"
      sha256 "1f224f87b1a54826b9be2bb00a5f824117c7cd99e585b6b5f51979dd1029ffe9"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.68/candle-0.13.68-darwin-x64.tar.gz"
      sha256 "f93095c463bcecdfc4a53e85307ddd4a662b768cb56205af33e8e0af551c70d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.68/candle-0.13.68-linux-arm64.tar.gz"
      sha256 "3e2072310097552c3d577d8c7601c0d2853de5182feb420f693d454d800d140c"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.68/candle-0.13.68-linux-x64.tar.gz"
      sha256 "26c42166c931ca996e9126f409cd66723ba476ad873c7d235278701ed80457d0"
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
