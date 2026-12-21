# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.41"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.41/manina-darwin-arm64.tar.gz"
      sha256 "047bfb70952d984f6dc19d0e9fc6d4f60b3985a4b61606aa93750b4eb4567b15"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.41/manina-darwin-x64.tar.gz"
      sha256 "4b28d80da8de8b97341fc789a82faea4fec4c5160c0acd8b53239abb8ccb8d27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.41/manina-linux-arm64.tar.gz"
      sha256 "5de1bb1a7c1d10ec14c1658ba20d6c8d52168b91ff99f54ebaa43f379c6687ca"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.41/manina-linux-x64.tar.gz"
      sha256 "6f9da064b479da7a223b2aec7749f7632f346735426e4621fc13ba52f3d34411"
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
