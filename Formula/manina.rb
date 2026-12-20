# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.33"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.33/manina-darwin-arm64.tar.gz"
      sha256 "d0399553f9ed01c673121c139895597263232608fe7b0f71213562345f77d2ba"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.33/manina-darwin-x64.tar.gz"
      sha256 "0d5beb2a20640d5bfcd5dba4fe18e7a2595a19b7304867fb9a15de1263cd0483"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.33/manina-linux-arm64.tar.gz"
      sha256 "94c15dbaa6993294f975116869bd7eeb862c6ffe1dffed97bd21a8ba2ec60570"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.33/manina-linux-x64.tar.gz"
      sha256 "699513170e1766de048e72c7ed68ca93e312f9fc27cb21b669f19b7939acadfb"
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
