# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.19"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.19/manina-darwin-arm64.tar.gz"
      sha256 "1fa0de2e2f4751f999553b6f0ad11840612d1a211404fba0d0043c4fa9acea1f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.19/manina-darwin-x64.tar.gz"
      sha256 "024a4274a45dcd9efe6e92a9f5e2427f04319400ee7ef377ebca6f4956ebf49a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.19/manina-linux-arm64.tar.gz"
      sha256 "1e23a7ca05b48c5bce8db37678aa654ccdd5adcdc1ec016b1dbdcee7afd30c68"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.19/manina-linux-x64.tar.gz"
      sha256 "5dce3d3b894d2476a26fe2004366fa625574867d7bc4e36b890c86c328cc254d"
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
