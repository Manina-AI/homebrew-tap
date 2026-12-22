# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.43"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.43/manina-darwin-arm64.tar.gz"
      sha256 "66669089123076a427255a0b545bf9b22cebe6c619e2c6235b1169b0fe015f47"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.43/manina-darwin-x64.tar.gz"
      sha256 "dedb6abd195d040c82ae4a1aafb2ce3af2eb147576e3d3857286638b60b4e74f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.43/manina-linux-arm64.tar.gz"
      sha256 "981949e1c589779af456123a980a65fe92b883f0f0c7e21aecbde6d25d54d54b"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.43/manina-linux-x64.tar.gz"
      sha256 "9ce5d225b61e18050ab5b331fef14f57c02a751e988565c5903f376ac980855b"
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
