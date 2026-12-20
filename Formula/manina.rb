# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.31"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.31/manina-darwin-arm64.tar.gz"
      sha256 "83ed9efae3d7417fcaf7c41d51c28e9ba2d4b31c1795fb9a86794481a9b83aa3"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.31/manina-darwin-x64.tar.gz"
      sha256 "80018bcaac0ee5d023b7cdd16859fce36c93227c8e9c99205d91313d1fa24ccb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.31/manina-linux-arm64.tar.gz"
      sha256 "d1cbf2b09dc1a5a9a04c6fa297039030aaabc01cb2c4412f6e8dfb92e6720329"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.31/manina-linux-x64.tar.gz"
      sha256 "ca2dcc74f0d52f2e40b0d2c5f752c820dcafd7be5039a9b68a79eb6da8ff0536"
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
