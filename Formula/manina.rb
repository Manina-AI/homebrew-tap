# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.36"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.36/manina-darwin-arm64.tar.gz"
      sha256 "a84e72b9a3f1b52c0b46ce141cde3f31274ee875e6d4f09de54ed67e27e75935"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.36/manina-darwin-x64.tar.gz"
      sha256 "e34d30efd822f1eb65d93d87878264d4ab6fd4407dce37bc7a28b35c6e24e664"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.36/manina-linux-arm64.tar.gz"
      sha256 "f06616fccb8e903d77b3f3db9a3420120628495b485806aaeadc5914cf89240f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.36/manina-linux-x64.tar.gz"
      sha256 "2cee62093e22b71e303834a6ba2a717f60a8311d30c20356a968ba571d667fff"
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
