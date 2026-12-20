# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.37"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.37/manina-darwin-arm64.tar.gz"
      sha256 "31c06f93486556cdcb3f0ae208bb8f8f9dc24ecf4c0b5c006f371359b98e2697"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.37/manina-darwin-x64.tar.gz"
      sha256 "3b4f1fec18b9a26aca9490ccaea472096a6a671aa2916d9b99c674bc72cb1e1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.37/manina-linux-arm64.tar.gz"
      sha256 "f36241c7e0d6fbc3d206f535c45efc0d4b3d1a1f99a63406f11d88b72c4b6398"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.37/manina-linux-x64.tar.gz"
      sha256 "16ff48506dbfda1e65d37e3092cd5a21a12c5f0f2f5edc3263d1402ce9d4dacc"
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
