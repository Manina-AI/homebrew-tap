# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.25"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.25/manina-darwin-arm64.tar.gz"
      sha256 "3cb38f7ab9092e867c305f461f7c3171b7107a576186a23fdc7252243f068668"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.25/manina-darwin-x64.tar.gz"
      sha256 "aede33de7814896a4a18a48b06c548cbe1e7e83b89cd2e5ba4fd704086d6c5ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.25/manina-linux-arm64.tar.gz"
      sha256 "01940331754c355ac80442a79452f46f6926903948bcc45d17cd8eb31bbbcc9c"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.25/manina-linux-x64.tar.gz"
      sha256 "edc08b0bec6c3423466548f31f0b1d7463613055718319c7544816af4f7a2385"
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
