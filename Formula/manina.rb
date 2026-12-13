# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.17"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.17/manina-darwin-arm64.tar.gz"
      sha256 "b4fb576fb33734060f88f29369988633561e518bda32b2a66ae2f00feddfdf75"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.17/manina-darwin-x64.tar.gz"
      sha256 "3ec4687ea95689876b23066d8d503b2b3eb75e523e2408f388d89cab717b0b26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.17/manina-linux-arm64.tar.gz"
      sha256 "e58b084dc7f894332f72b48f892d191825ed17e60181888d7f187aa2836a5527"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.17/manina-linux-x64.tar.gz"
      sha256 "765a291e829cd5c747fea92c8890b538e9137fcaf02cb6fdf6933eff44f2a866"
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
