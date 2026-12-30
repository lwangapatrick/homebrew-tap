#!/usr/bin/env bash
set -euo pipefail

TAG="${1:-}"
if [ -z "$TAG" ]; then
  TAG=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/lwangapatrick/zerven/releases/latest" | sed 's#.*/##')
fi
VER="${TAG#v}"

if [ -z "$VER" ] || [ "$VER" = "releases" ]; then
  echo "ERROR: could not resolve latest zerven release version (got '$TAG')" >&2
  exit 1
fi

CHECKSUMS=$(curl -fsSL "https://github.com/lwangapatrick/zerven/releases/download/v${VER}/checksums.txt")

sha_for() {
  local target="zerven_${VER}_${1}.tar.gz"
  local sum
  sum=$(printf '%s\n' "$CHECKSUMS" | awk -v f="$target" '$2 == f { print $1 }')
  if [ -z "$sum" ]; then
    echo "ERROR: missing SHA256 for $target in checksums.txt" >&2
    exit 1
  fi
  printf '%s' "$sum"
}

SHA_DARWIN_ARM64=$(sha_for "darwin_arm64")
SHA_DARWIN_AMD64=$(sha_for "darwin_amd64")
SHA_LINUX_ARM64=$(sha_for "linux_arm64")
SHA_LINUX_AMD64=$(sha_for "linux_amd64")

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FORMULA_PATH="$(cd "$SCRIPT_DIR/.." && pwd)/Formula/zerven.rb"

cat <<EOF > "$FORMULA_PATH"
# typed: false
# frozen_string_literal: true

class Zerven < Formula
  desc "Zero-dependency, zero-OS (FROM scratch) static & SPA HTTP server in pure Go stdlib"
  homepage "https://github.com/lwangapatrick/zerven"
  version "${VER}"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lwangapatrick/zerven/releases/download/v${VER}/zerven_${VER}_darwin_arm64.tar.gz"
      sha256 "${SHA_DARWIN_ARM64}"
    else
      url "https://github.com/lwangapatrick/zerven/releases/download/v${VER}/zerven_${VER}_darwin_amd64.tar.gz"
      sha256 "${SHA_DARWIN_AMD64}"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lwangapatrick/zerven/releases/download/v${VER}/zerven_${VER}_linux_arm64.tar.gz"
      sha256 "${SHA_LINUX_ARM64}"
    else
      url "https://github.com/lwangapatrick/zerven/releases/download/v${VER}/zerven_${VER}_linux_amd64.tar.gz"
      sha256 "${SHA_LINUX_AMD64}"
    end
  end

  def install
    bin.install "zerven"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zerven -version")
  end
end
EOF

ruby -c "$FORMULA_PATH"
echo "Updated Formula/zerven.rb -> v${VER}"
