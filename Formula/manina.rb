# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.32"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.32/manina-darwin-arm64.tar.gz"
      sha256 "c17643b7de28cc72937b60603951797cfd76383226b594f77f8255797fade503"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.32/manina-darwin-x64.tar.gz"
      sha256 "0a70871f4b9d3194deb1aa844d45c000f4ce9bf545efe047d847b9cd25497ddc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.32/manina-linux-arm64.tar.gz"
      sha256 "b3b4352941c05e626baacc4a231b75b1fe3f40cc94a32d4398baccdffda341a8"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.32/manina-linux-x64.tar.gz"
      sha256 "1c97d56b4909d9dd96d65a58e73fccdcbda65dcb56b0210b18fea69adace58c1"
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
