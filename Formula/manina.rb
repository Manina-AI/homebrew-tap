# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.38"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.38/manina-darwin-arm64.tar.gz"
      sha256 "a7ca8e9335a4c3641e0f1f8a00a24cd2e908bc9728cfbe32c826989c009d5691"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.38/manina-darwin-x64.tar.gz"
      sha256 "abbfeec81f4e343e4691d4da799b9542651901883dc9808959356a78bba8c4e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.38/manina-linux-arm64.tar.gz"
      sha256 "fffa7405a0c3723cce18138c138f911b5952801d61845316709ebe85ece1f1ea"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.38/manina-linux-x64.tar.gz"
      sha256 "6d3aff4acae93aeb4977454845ada78d4453324c312692c8f29e27adc7b9765c"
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
