cask "zerven" do
  name "zerven"
  desc "Zero-dependency, zero-OS (FROM scratch) static & SPA HTTP server in pure Go stdlib"
  homepage "https://github.com/lwangapatrick/zerven"
  version "1.4.0"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "zerven"

  on_macos do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_amd64.tar.gz"
      sha256 "e1f42d3144eccb9759e30f1a159b3839dd699ac5483a546d1dc9ed28c701d1c4"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_arm64.tar.gz"
      sha256 "5a21fd9a7aec8b6064dc4fd7a7d232864f33a1d96364b2c9dc7b7d6a69d8c37e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_amd64.tar.gz"
      sha256 "b654ed3fbcd7e54d17a1f793c7d0c3a5637d6b94d5e7edc2ffa58b9f1b1d2d97"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_arm64.tar.gz"
      sha256 "4e50af04bde47cdf157f0c9d17a5dc77eb4bf85b2ca6b317ad8e9c5ab69098ea"
    end
  end

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/zerven"]
    end
  end
end
