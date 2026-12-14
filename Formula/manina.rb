# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.18"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.18/manina-darwin-arm64.tar.gz"
      sha256 "885f144e038a44f9065a8bb920dc610e9c2f6fc96ab95e6d56a34969bec7dc53"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.18/manina-darwin-x64.tar.gz"
      sha256 "4b4ee8508dd827a92ff372c4b64ca84f7f29144747893af8f5ae824f30bc4aeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.18/manina-linux-arm64.tar.gz"
      sha256 "a6c8f3235918d1992f827c47a5105575bf09e5a5f446b02ae2de90b74c7c28fc"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.18/manina-linux-x64.tar.gz"
      sha256 "df981a9b7d2ad80c0f7e6f562bc701b8a359651b82997855fb7dcc145a059ac5"
    end
  end

  def install
    # The whole archive: the program finds its helpers (the AirPlay receiver, Manina.app) in native/ beside it.
    libexec.install Dir["*"]
    # A script that runs the program from libexec, so it finds native/ there.
    # No update notices: brew upgrade updates it.
    (bin/"manina").write_env_script libexec/"manina", MANINA_NO_UPDATE_CHECK: "1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/manina --version")
  end
end
