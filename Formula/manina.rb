# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.56"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.56/manina-darwin-arm64.tar.gz"
      sha256 "34a402f7bf9171f2944267368c711a1301ae405ce74a29333a886a59336e9d98"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.56/manina-darwin-x64.tar.gz"
      sha256 "62109a109d724673807e5af556fb658ef4a839976a3fd982e90b5fb66e455c23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.56/manina-linux-arm64.tar.gz"
      sha256 "8aa66f244b154cfdff6923e168d2506440b7725bc04b1f6093db510540db53b9"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.56/manina-linux-x64.tar.gz"
      sha256 "839c19a060cb62b162262011943636dd44f2c9d52f848acbcfe81c3d9a232e42"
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
