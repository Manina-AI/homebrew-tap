# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.54"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.54/manina-darwin-arm64.tar.gz"
      sha256 "b1d516ef9d85803da1daa6482543f2584b7c66ad5c58f195b0e162191164d2f7"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.54/manina-darwin-x64.tar.gz"
      sha256 "f70e9830bdc7a9603d46c80584be6c4e78d9acf86720841b5f6acbec0db1887e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.54/manina-linux-arm64.tar.gz"
      sha256 "acab3e19dfe169f982e7b7c06b8cc7393f6352886c75301a45fe402e8f1e1496"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.54/manina-linux-x64.tar.gz"
      sha256 "d443d304ca947c6e6227eb5f5a50a3b116eab669a6c581925f69e049b7ea16ec"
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
