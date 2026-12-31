# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.65"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.65/manina-darwin-arm64.tar.gz"
      sha256 "fcb8f760cd367663be09930d8daca73e848544e645a5fc5b0fec07507b6cb19a"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.65/manina-darwin-x64.tar.gz"
      sha256 "34f2c3ffec03b142dd770e1660d9a74873c2369757b6729870a145a22ca86b03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.65/manina-linux-arm64.tar.gz"
      sha256 "eec3c713dbc08fae4b851c24fbe4710ba5b359093827126dcf053784ea86be8b"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.65/manina-linux-x64.tar.gz"
      sha256 "e9e7d5e1e040944c2af77e39b6f14ab7204738042fffcd74090d1d712955da08"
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
