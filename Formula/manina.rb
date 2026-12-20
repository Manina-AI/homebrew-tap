# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.35"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.35/manina-darwin-arm64.tar.gz"
      sha256 "bc3231c6ede45bfc637394784843ed29916da071cc6787a4812f51a93d3a6017"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.35/manina-darwin-x64.tar.gz"
      sha256 "4ba198a8b121ae78c88af13524f56e6962b17d91d1fa07ad8409f0210eacaba2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.35/manina-linux-arm64.tar.gz"
      sha256 "2f4cc8dd0c988b1ee30eeb7c7ad20a76b91b5c49f08d740197d2845a850d617a"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.35/manina-linux-x64.tar.gz"
      sha256 "35b1d84095535b0bfe3d0ecf80ef2f03075ac15a7c05bdde25355534d218d618"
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
