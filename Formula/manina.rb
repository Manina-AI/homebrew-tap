# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.22"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.22/manina-darwin-arm64.tar.gz"
      sha256 "6dd617a32b93a06084e1b203335c81e082333dc2f44a3d5d3def65707167c1cc"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.22/manina-darwin-x64.tar.gz"
      sha256 "08cc0edc9a82da965e0c6a12b1f21d5076ce3043d685be8fcc44c181d0695518"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.22/manina-linux-arm64.tar.gz"
      sha256 "935b4d0a99c4d4540bb9d33b52e9bc15aa4a529ddf56cb035b44a81bf155d533"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.22/manina-linux-x64.tar.gz"
      sha256 "720fb130faaff0f21194f39d1366061c809b837e2f572c86d3727893db441b65"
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
