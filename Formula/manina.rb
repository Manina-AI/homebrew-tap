# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.27"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.27/manina-darwin-arm64.tar.gz"
      sha256 "f7a50ee3751be263b36bcc2f586ecab1fe9f3df4621dc79ccb2d0641cef10810"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.27/manina-darwin-x64.tar.gz"
      sha256 "cc46001584a3784c125b43b49f27edac6636e2471ac58fc725c5d8024cce1874"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.27/manina-linux-arm64.tar.gz"
      sha256 "286745070f08f34273a4f5b87a011716b951a7e9777e8ef86d127ba81a00e227"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.27/manina-linux-x64.tar.gz"
      sha256 "093976221e8735f3e97fdd35bdae6526136e45a0a976a8bbfc39e56a1e97516c"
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
