# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.23"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.23/manina-darwin-arm64.tar.gz"
      sha256 "b14bfdacfa78a1d59195cca58f5033b67acd43a876e272c8a06196f2db1362c7"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.23/manina-darwin-x64.tar.gz"
      sha256 "59825f73bb4edea24e968ba0754c908e410fa37a944207131fff56f88b73989d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.23/manina-linux-arm64.tar.gz"
      sha256 "b1f708e87367a04baf8139c6d8364566740ba45d98a3a2f0475c914b1bde838f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.23/manina-linux-x64.tar.gz"
      sha256 "eea5198a2d747370038fbcb276a41610308e8f2f4839aeb99c1ea1011f1dadb0"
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
