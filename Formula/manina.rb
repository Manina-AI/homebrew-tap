# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.46"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.46/manina-darwin-arm64.tar.gz"
      sha256 "2762d10badfe046e0fa83074fc306bc2dfa187decd93debdfb2db42b0fea2d50"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.46/manina-darwin-x64.tar.gz"
      sha256 "a21fd75a1ae98fdced7e76222af1dbc7f65c7fdedc399e6b56b6188b44893eb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.46/manina-linux-arm64.tar.gz"
      sha256 "8036cecc879ceddbd89712aeaede41c9a4658fcb2dd8ffc3240087626fe76570"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.46/manina-linux-x64.tar.gz"
      sha256 "e3c1ae19a3a1556599f8128f6daccc3e554e87be5e62783a914927d77157da97"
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
