class Musicforprogramming < Formula
  desc "A terminal player for musicforprogramming.net, written in Rust."
  homepage "https://github.com/pivoshenko/musicforprogramming"
  version "1.4.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.3/musicforprogramming-aarch64-apple-darwin.tar.gz"
      sha256 "5826018c42294b81268eecc3147c18c66bae05e9e416eccffbf6579fca496016"
    else
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.3/musicforprogramming-x86_64-apple-darwin.tar.gz"
      sha256 "462e5016ef97acc54fb4280a9771df42c3b5d73af840bbd0cd07c41c9e250535"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.3/musicforprogramming-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "593b1a09032a684a40c7b3f3e08ff59386f4e828f0867fa9ce00565535462154"
    else
      url "https://github.com/pivoshenko/musicforprogramming/releases/download/v1.4.3/musicforprogramming-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ae3a6aef9012b24ae5878b55fd601ecafbaff7694fa27ed34a53c8f0cf4cd4e"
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
