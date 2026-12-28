# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.58"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.58/manina-darwin-arm64.tar.gz"
      sha256 "48d8b7845254d8e92080acec14fecb72e5869822d2193b2b76960005ce3f8477"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.58/manina-darwin-x64.tar.gz"
      sha256 "894bc814020b97f33e35e76a2687cde1036220b36d95872788920e9f0422e301"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.58/manina-linux-arm64.tar.gz"
      sha256 "0110300b33e9cd929527c89bed292d24e05dce5582ad87c275460ab93ed4775c"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.58/manina-linux-x64.tar.gz"
      sha256 "c1491a7078445b1ba92dace7218427aa20cbadb53be2cd29134fffbe1cc96d73"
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
