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
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
mkdir -p "$REPO_ROOT/Casks"
CASK_PATH="$REPO_ROOT/Casks/zerven.rb"

cat <<EOF > "$CASK_PATH"
cask "zerven" do
  name "zerven"
  desc "Zero-dependency, zero-OS (FROM scratch) static & SPA HTTP server in pure Go stdlib"
  homepage "https://github.com/lwangapatrick/zerven"
  version "${VER}"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "zerven"

  on_macos do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_amd64.tar.gz"
      sha256 "${SHA_DARWIN_AMD64}"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_arm64.tar.gz"
      sha256 "${SHA_DARWIN_ARM64}"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_amd64.tar.gz"
      sha256 "${SHA_LINUX_AMD64}"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_arm64.tar.gz"
      sha256 "${SHA_LINUX_ARM64}"
    end
  end

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/zerven"]
    end
  end
end
EOF

ruby -c "$CASK_PATH"
echo "Updated Casks/zerven.rb -> v${VER}"
