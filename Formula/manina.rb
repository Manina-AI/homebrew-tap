# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.50"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.50/manina-darwin-arm64.tar.gz"
      sha256 "9d8e2bc32dcdaa492d3b1ef5d3fc1f534fca5e2a293b642e6ca7798ac42b72af"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.50/manina-darwin-x64.tar.gz"
      sha256 "2342357a5fc3653207cdd76963769981d6ba6c79948b148079a2b5cafd949c74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.50/manina-linux-arm64.tar.gz"
      sha256 "40b18899be60d964468b40d2f56e95ebc7c8566bc8d3ce0df8cfc57c68f3ec79"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.50/manina-linux-x64.tar.gz"
      sha256 "eedf68b48b01d68d3bbda081453d24b6e57f69fd08c7bb47731a8ae08bd2efc2"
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
