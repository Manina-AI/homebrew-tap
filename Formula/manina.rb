# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.62"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.62/manina-darwin-arm64.tar.gz"
      sha256 "09e353437d8fafa9350a0c8ad9cdac6add41a9a6ee532b21e250fcdfb87679e1"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.62/manina-darwin-x64.tar.gz"
      sha256 "5a366105f64721d7c2329ed99152d6e4ca5ac4c0be02b3839d0b2a548239320f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.62/manina-linux-arm64.tar.gz"
      sha256 "e0faba7dcb6b3c3bee5e66ee02ac2ad397873a3cf22847a054fa41876dad417f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.62/manina-linux-x64.tar.gz"
      sha256 "ac86e0b155658056ab96fc4a685e97168c68cdb03d2a7856e5addd10b9b50911"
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
