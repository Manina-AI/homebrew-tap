# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.29"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.29/manina-darwin-arm64.tar.gz"
      sha256 "58c2e1e408f43fcc870c91fb86a1c4d92d2f852171ca8c0bc7c7cbd45a500f98"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.29/manina-darwin-x64.tar.gz"
      sha256 "87e24a72c72aec5f11f4a55e151220bd5e90aa915970556342532c83c646504f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.29/manina-linux-arm64.tar.gz"
      sha256 "907809da1a96cd35b6f50d9e701fd403cc6749b3cea589fabce26a143a7bf71e"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.29/manina-linux-x64.tar.gz"
      sha256 "2daaec46b3e0966e631724516528a7695c549c1f7539561e04bd4d8701df4f37"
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
