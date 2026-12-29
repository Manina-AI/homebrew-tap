# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.59"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.59/manina-darwin-arm64.tar.gz"
      sha256 "c18944ee903532e2122373bfb7dfc01b514ea9f4be72dbc2fdaa0dd9f313693a"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.59/manina-darwin-x64.tar.gz"
      sha256 "81a4a636620a51ccbc055173ccb580348dc2037da07cd317f00e4ba9e7c81dd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.59/manina-linux-arm64.tar.gz"
      sha256 "8b007785f642e305edd7bf51f191b397ec8d929a061d6029ef3b244ee9f0967c"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.59/manina-linux-x64.tar.gz"
      sha256 "ce15a7d266f401392971de369f0204a3eb1fbeb7b8eb3d94bca11ff49ffd4074"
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
