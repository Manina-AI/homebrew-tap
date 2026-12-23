# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.44"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.44/manina-darwin-arm64.tar.gz"
      sha256 "09794554b127eeff112c6afe91af1f5b46c31c90e9c5a3f0498d03a988369c2f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.44/manina-darwin-x64.tar.gz"
      sha256 "85308128e7d558b91e129aca68ff2f72cb8a1d2653287bf15ddab4114125b5fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.44/manina-linux-arm64.tar.gz"
      sha256 "20fb177d52e6f84c65a2aa9bd7f8894e46539b42ce1fe1527c9cd162abc05613"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.44/manina-linux-x64.tar.gz"
      sha256 "a96053fe99acbb31ef9b2ef387566f16dc2e922e3800da2b00c4ec2681705dc5"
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
