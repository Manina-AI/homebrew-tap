# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.28"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.28/manina-darwin-arm64.tar.gz"
      sha256 "e3d34cae08d69c10c99ef16a41f44b8faf82cff7221b492893f1f65c620d77c4"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.28/manina-darwin-x64.tar.gz"
      sha256 "659e14880ea93a6b29a8c971c7b1e4e310cea1441103c43f68dff2d7d77c9824"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.28/manina-linux-arm64.tar.gz"
      sha256 "2982148b9fe29977ee19e094d905bf8eac321ff7cc824cdf289813e91406abb7"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.28/manina-linux-x64.tar.gz"
      sha256 "4d4be4119d24e2fbc946c83ef744dbb7286dba8bb83dd946da4a0df79678dac0"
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
