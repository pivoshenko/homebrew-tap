class Musicforprogramming < Formula
  desc "A terminal player for musicforprogramming.net, written in Rust."
  homepage "https://github.com/pivoshenko/musicforprogramming"
  version "1.4.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.4/musicforprogramming-aarch64-apple-darwin.tar.gz"
      sha256 "e6e0566ca3fad3ce3ac9272501f7872ad35387f2ef125754b19fdaeb1c26ffd6"
    else
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.4/musicforprogramming-x86_64-apple-darwin.tar.gz"
      sha256 "c53fbcf79eee59203b839fa7368247269fb1d18917f59250a0e0c454c5cc47d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.4/musicforprogramming-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49c32a005025a5f1f0d71299acc154d052a711645e412736c307c56e22738710"
    else
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.4/musicforprogramming-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11ff693b7754e735aac20c157f0e9a84ab9ce4af3129e1d0422e7ca8f3d9a3ba"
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
