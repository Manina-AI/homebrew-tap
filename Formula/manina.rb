# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.30"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.30/manina-darwin-arm64.tar.gz"
      sha256 "d2fef63fb6aca76dbf2bd1432f8c1790c0b99551e395ecc2bbaa45e6a0fe66e9"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.30/manina-darwin-x64.tar.gz"
      sha256 "383ab948b4e484141e890e4bc66ac9c6da999d79d9f9f9b9291bc4b22cee6399"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.30/manina-linux-arm64.tar.gz"
      sha256 "97af92dfcdf37da170b8316bf3ce60770da90dd18948b407b75ee9de638457f6"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.30/manina-linux-x64.tar.gz"
      sha256 "001f1bc6f7d5492f355112624400e08a53108059f7ec7aee81790aa5e1c5194e"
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
