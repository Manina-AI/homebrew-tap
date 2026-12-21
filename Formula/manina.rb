# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.40"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.40/manina-darwin-arm64.tar.gz"
      sha256 "c43b1fc7f08a8d2660460e13b77ddeb059efa8499cddb1f702516ab344df890b"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.40/manina-darwin-x64.tar.gz"
      sha256 "5aca828c0cd2d8a150e5f7c6fbe0b4a95d1bcc538e5d323ac9ddae48585e803c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.40/manina-linux-arm64.tar.gz"
      sha256 "fe6742984ad79060f44311991a556e6d34566a57aaf0b85a365bf538d4c3cba5"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.40/manina-linux-x64.tar.gz"
      sha256 "f648f3f16ccf6aff06d9d54e650b4f33f5418284f1871676d92fea1c716079f9"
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
