# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.24"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.24/manina-darwin-arm64.tar.gz"
      sha256 "4e46e550b9ab0227b5bea29b2334f0565be056789867b3b44a552e6a33a361b7"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.24/manina-darwin-x64.tar.gz"
      sha256 "b6003157849d3474172d8027d40b3d7127537e4f89c1f8baeb30f6b69c1b256a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.24/manina-linux-arm64.tar.gz"
      sha256 "e41e3f095b7c31df017d26a3286a20a5a071f324f10209a07c7076204838f6ab"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.24/manina-linux-x64.tar.gz"
      sha256 "3065571be9d576f5e23c8de6d0d82ee9056b6912585e91e3954396b22ebc4b0a"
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
