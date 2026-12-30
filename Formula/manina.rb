# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.64"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.64/manina-darwin-arm64.tar.gz"
      sha256 "7a9089b50c110d1374f56a401780c8f1990c597eb2af8b18a25b33c0b15b4d92"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.64/manina-darwin-x64.tar.gz"
      sha256 "73c27bae700d548a45a7871ad835b3fca1ff58aa055d01176fee632114e733b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.64/manina-linux-arm64.tar.gz"
      sha256 "f18b991f1b93641cbf179906b0c6ec546a811a11028d3758b98a78b468ddce27"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.64/manina-linux-x64.tar.gz"
      sha256 "50796b09012b8336c8d6706e75566e23b4addc4a04ff6a5afc2f12540acd7b96"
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
