# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.61"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.61/manina-darwin-arm64.tar.gz"
      sha256 "a61f9584904e97315606d2e372ede5cf0d7e3fb2b81b376e40a4527ce9bbb64f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.61/manina-darwin-x64.tar.gz"
      sha256 "629477289c9b0f25466c1073ba81fab47ba08d88b54beb68c535ce500f390233"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.61/manina-linux-arm64.tar.gz"
      sha256 "0e07dcd1ae221ef2f794fbe6b533815b4fee0fb0533a403f6e363dc2efa3fd77"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.61/manina-linux-x64.tar.gz"
      sha256 "f8fc87a866ada497723edb2ee918a1af7369896cc1dc79e2d381fec1c409b972"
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
