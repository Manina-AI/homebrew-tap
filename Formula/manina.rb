# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.53"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.53/manina-darwin-arm64.tar.gz"
      sha256 "85b749c1f1c860c25dd71bac53b5b163b981bbf5d440dd54d657e9fa6c2aeddc"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.53/manina-darwin-x64.tar.gz"
      sha256 "3504d449731a5a65424ecbbcda3451a9f6f8f5effc3b9142a9a8cc0ddeec8b3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.53/manina-linux-arm64.tar.gz"
      sha256 "01ec49b1b1b4ea13fe3b56716120ef09c99db17a4c251114484b158b38192ace"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.53/manina-linux-x64.tar.gz"
      sha256 "bfbb3a8c2c10de6242ca44eb4fcaada84438a2e4c4d57d9278a31974bdd999d9"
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
