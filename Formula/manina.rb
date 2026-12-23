# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.45"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.45/manina-darwin-arm64.tar.gz"
      sha256 "9328e996689c51137cc025c724e29dd12c7a15ec465b71c6cae24303d4b6fb6a"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.45/manina-darwin-x64.tar.gz"
      sha256 "1aefa084925ed9aa8e21a5d643559f7a9e443cb0490f35852867749328764e75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.45/manina-linux-arm64.tar.gz"
      sha256 "df2873eb4e840365f7a79f487d4f784f9e3c189ea654c10a98d67b5c5a707388"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.45/manina-linux-x64.tar.gz"
      sha256 "2f1d1f59734461549271dfa22960fa108a584da9e5daf5e0352c3b9b6d88cfb5"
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
