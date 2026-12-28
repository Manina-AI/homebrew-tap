# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.57"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.57/manina-darwin-arm64.tar.gz"
      sha256 "7b514a500fb28df7ee4a0d374d0a12c4a06925070dc1f92c24ff506ddbc6ab4b"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.57/manina-darwin-x64.tar.gz"
      sha256 "78d854fcdd6a1f2cfdf0d97a515eff998fad12fd32f02cf1c0483070ceab1896"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.57/manina-linux-arm64.tar.gz"
      sha256 "8d0a26468ade7ffe7ef551e1edbf94f240ae6a3fa9044aa4e6d45458b2fe55b7"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.57/manina-linux-x64.tar.gz"
      sha256 "27d1a5ddefa002e8dbc1bfabec6bdcd81aa638e1d97affbd9f5cc4b6f224e130"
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
