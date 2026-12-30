# typed: false
# frozen_string_literal: true

class Zerven < Formula
  desc "Zero-dependency, zero-OS (FROM scratch) static & SPA HTTP server in pure Go stdlib"
  homepage "https://github.com/lwangapatrick/zerven"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lwangapatrick/zerven/releases/download/v1.1.0/zerven_1.1.0_darwin_arm64.tar.gz"
      sha256 "e02fbabb06fb0a751abe9d7af796bc464d8f6999fcc138aae375ca2148d94b12"
    else
      url "https://github.com/lwangapatrick/zerven/releases/download/v1.1.0/zerven_1.1.0_darwin_amd64.tar.gz"
      sha256 "373a6ef6b40e97fbde00ec82ea61ecc74f9e7dd7ec93d236430f2cd007d8e146"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lwangapatrick/zerven/releases/download/v1.1.0/zerven_1.1.0_linux_arm64.tar.gz"
      sha256 "51cd7c9b4679890db17ed6539e1c059d483dd04ede41b291045e4d09930dd67b"
    else
      url "https://github.com/lwangapatrick/zerven/releases/download/v1.1.0/zerven_1.1.0_linux_amd64.tar.gz"
      sha256 "e15b7264e7b54aa6b1cb41a76e1af3211f83837127b3f9134f72c4878a6f8534"
    end
  end

  def install
    bin.install "zerven"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zerven -version")
  end
end
