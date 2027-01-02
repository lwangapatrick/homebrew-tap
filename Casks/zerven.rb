cask "zerven" do
  name "zerven"
  desc "Zero-dependency, zero-OS (FROM scratch) static & SPA HTTP server in pure Go stdlib"
  homepage "https://github.com/lwangapatrick/zerven"
  version "2.0.3"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "zerven"

  on_macos do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_amd64.tar.gz"
      sha256 "4737dc9e844121ad96fe201bff7c987fba45b64d2e95c1259dcd8b408e4bc23c"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_arm64.tar.gz"
      sha256 "744df7cd249c9d75c89654651ca357f5af11be6117b22c2706aabc00d4b5aecc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_amd64.tar.gz"
      sha256 "a3d02d253580213818d80763347290a4a1b14823c2b32329e9cda788aa7e46f2"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_arm64.tar.gz"
      sha256 "45f37a1314305f0769b29383c0996dbe29192a174f2adbea1490b6fcdc9f02ba"
    end
  end

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/zerven"]
    end
  end
end
