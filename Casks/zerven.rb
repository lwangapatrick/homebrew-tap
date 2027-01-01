cask "zerven" do
  name "zerven"
  desc "Zero-dependency, zero-OS (FROM scratch) static & SPA HTTP server in pure Go stdlib"
  homepage "https://github.com/lwangapatrick/zerven"
  version "2.0.1"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "zerven"

  on_macos do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_amd64.tar.gz"
      sha256 "add0000de6f582ac4366084baf6e913693bf0bdc541bcac07dd483f0740d9c6a"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_darwin_arm64.tar.gz"
      sha256 "699224c4d1157c33e84709cfc854a5d484c2cfa86da7f87ed7d0695c64cb723d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_amd64.tar.gz"
      sha256 "f997884e8526f991767b89bc359cc35ba9dafc5287ca483f1e154ddef0bbb414"
    end
    on_arm do
      url "https://github.com/lwangapatrick/zerven/releases/download/v#{version}/zerven_#{version}_linux_arm64.tar.gz"
      sha256 "a139c3d8fa12018f4590b3a6c054953b61214ab9b54340cc4fb8db63412cefc1"
    end
  end

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/zerven"]
    end
  end
end
