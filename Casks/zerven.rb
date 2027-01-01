cask "zerven" do
  name "zerven"
  desc "Zero-dependency, zero-OS (FROM scratch) static & SPA HTTP server in pure Go stdlib"
  homepage "https://github.com/lwangapatrick/zerven"
  version "1.9.0"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "zerven"

  on_macos do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_amd64.tar.gz"
      sha256 "17fd3655658ba0a32193448fdfce839272006325d9e9bebcd8ad7c2cbd737fc5"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_arm64.tar.gz"
      sha256 "1e843e6a77c715fd037b44cb23c8fe5f730036a60378ae9cf80b4ee513c1ac68"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_amd64.tar.gz"
      sha256 "7133db02e9b5a518d49d227cc0aabd20ec2f082570a5ff92772e61d072fa5f6c"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_arm64.tar.gz"
      sha256 "a9037afc8f47db5fe01e011813bb3672e91cac699e294ac8813c2d8ed4ae59a3"
    end
  end

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/zerven"]
    end
  end
end
