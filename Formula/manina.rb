# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.51"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.51/manina-darwin-arm64.tar.gz"
      sha256 "9ec0393d82a2daa4ece21047fae8fe59e4ddcbbdee747e80fc272965c899e349"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.51/manina-darwin-x64.tar.gz"
      sha256 "f99dbaf72f5e5c2f98fff08abf5db21dc0563f1476fdacdbfd348b65f2077576"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.51/manina-linux-arm64.tar.gz"
      sha256 "40835108b4dcc2ad67abc852e05c2b8e394ffb6a28ac529f763c52d517766881"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.51/manina-linux-x64.tar.gz"
      sha256 "8b937fde63712664eec87f5f9f1f291ff605cdce982cf9b98016457b8bbb68d4"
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
