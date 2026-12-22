# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.42"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.42/manina-darwin-arm64.tar.gz"
      sha256 "ef2b26a1db7b253d1bcb674f38f302fe8190cb637b9fa38776b338ffa0ad2b46"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.42/manina-darwin-x64.tar.gz"
      sha256 "ea5f2dc0849e66a1c5aa8d087d35c8b69fd32cfdc2dec4760fccc75dee486249"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.42/manina-linux-arm64.tar.gz"
      sha256 "c98a69ff8e9233163032366358187d2992fee8efa2e3f4b5f32cccf469540e7f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.42/manina-linux-x64.tar.gz"
      sha256 "d600b165cfc14a96d9de9cd472cf43b26a37e2f1602b1a214c5830e976db51fb"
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
