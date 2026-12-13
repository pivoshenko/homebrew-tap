class Musicforprogramming < Formula
  desc "A terminal player for musicforprogramming.net, written in Rust."
  homepage "https://github.com/pivoshenko/musicforprogramming"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.5.0/musicforprogramming-aarch64-apple-darwin.tar.gz"
      sha256 "450bcafdcb105f10cfadfac64a0d1124bcd0c4428d6899f5d6156facdfe03f34"
    else
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.5.0/musicforprogramming-x86_64-apple-darwin.tar.gz"
      sha256 "1e6578e5e104246a98b99741c19557c750c4f05344b288722bf40f00a7893d4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.5.0/musicforprogramming-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aeb8b9a32968cc5c3adeeb39867dda252fb5813975ca8406b35ae71c1e7e902b"
    else
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.5.0/musicforprogramming-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "677493b733c51d1ce74771ee8253a04473e8152480d9f0f390ee07051b2f7b16"
    end
  end

  def install
    bin.install "mfp"
    bin.install "mfp-daemon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mfp --version")
  end
end
