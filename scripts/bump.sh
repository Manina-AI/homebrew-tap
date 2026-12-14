#!/bin/sh
# Writes Formula/manina.rb for a release of Manina-AI/manina.
#   sh scripts/bump.sh VERSION SHA256SUMS
# VERSION is the release's version without the "v"; SHA256SUMS is that release's checksum file.
set -eu

version=${1#v}
sums=$2
case "$version" in "" | *[!0-9A-Za-z.+-]* | [!0-9]*) echo "bump: \"$version\" is not a version" >&2; exit 1 ;; esac

sum() {
  value=$(awk -v file="manina-$1.tar.gz" '$2 == file { print $1 }' "$sums")
  case "$value" in
    [0-9a-f]*) [ ${#value} -eq 64 ] && { printf '%s' "$value"; return; } ;;
  esac
  echo "bump: $sums has no sha256 for manina-$1.tar.gz" >&2
  exit 1
}

darwin_arm64=$(sum darwin-arm64)
darwin_x64=$(sum darwin-x64)
linux_arm64=$(sum linux-arm64)
linux_x64=$(sum linux-x64)

dir=$(dirname "$0")/..
cat >"$dir/Formula/manina.rb.new" <<RUBY
# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "$version"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v$version/manina-darwin-arm64.tar.gz"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v$version/manina-darwin-x64.tar.gz"
      sha256 "$darwin_x64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v$version/manina-linux-arm64.tar.gz"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v$version/manina-linux-x64.tar.gz"
      sha256 "$linux_x64"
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
RUBY
mv -f "$dir/Formula/manina.rb.new" "$dir/Formula/manina.rb"
echo "Formula/manina.rb: manina $version"
