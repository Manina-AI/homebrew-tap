# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.55"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.55/manina-darwin-arm64.tar.gz"
      sha256 "ef37109ef9cfcd674ee3887597fde6d67009409e165d537bc7d6cfbf363104c9"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.55/manina-darwin-x64.tar.gz"
      sha256 "297652538a674ce8aca8a8a71539748e16cffb0db7a3e1ab81758cb3a9ef38b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.55/manina-linux-arm64.tar.gz"
      sha256 "7a8031ffbc29fab3b3c60f402acbc97d5eaf64579578b0052c640ed2c54abf47"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.55/manina-linux-x64.tar.gz"
      sha256 "39ae432ee26528ce570357dc72310ea7b19adf4fde25c5c92923edc859f55c05"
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
