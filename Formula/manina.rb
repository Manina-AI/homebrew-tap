# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.60"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.60/manina-darwin-arm64.tar.gz"
      sha256 "c44dc1a4c8b84ce54ce052df4eb4666eb3fa40ee297efb63974945454fe1edff"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.60/manina-darwin-x64.tar.gz"
      sha256 "72be3516ba2d72ebd14e9c13f6c138cc2da1f29ad9d97a5e5af850c26f85b73f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.60/manina-linux-arm64.tar.gz"
      sha256 "e8602cb9086009319d9dd5a730989e168e21ba6509b349a18208016840a999bc"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.60/manina-linux-x64.tar.gz"
      sha256 "8f47df335ce1388b655987af7a80f4a750c9784cf4be8dd23442d7b438ced5f6"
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
