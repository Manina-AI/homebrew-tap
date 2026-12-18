# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.26"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.26/manina-darwin-arm64.tar.gz"
      sha256 "dbc486ff7828244151bd0fe3f3203897cdcd76eb998f38938b22a8649357749d"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.26/manina-darwin-x64.tar.gz"
      sha256 "1645a55c322d834bc9a8cc8851e690c60a2615378dadb0a29c88d869a3a03bb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.26/manina-linux-arm64.tar.gz"
      sha256 "53ec37112b845f18cdff607e96692608ddfeec9c4d1c1efcfb5886451197e356"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.26/manina-linux-x64.tar.gz"
      sha256 "791525c367cde5f6b5d51aecbf713635885d883d2fcc567a60561aa8acd01a80"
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
