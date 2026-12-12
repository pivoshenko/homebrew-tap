class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.16.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.2/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "62a0405ec47a936de2dc8502d4b2043d01e1e7503a0b70b17ca8f2fe0e70d885"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.2/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "2752632863bbcc1db9e5962231a5a0449a3d3e2684c9386c870dd6753e2aae7c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.2/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f73a67603b506ed797b5b1e0c805489e25f6a586f04c120d52c6a241091859fb"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.2/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6216378de84c4317dae6a724f4b0e229875ca942a4adda260266bc4e3d0d69e2"
    end
  end

  def install
    bin.install "kasetto"
    bin.install "kst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kasetto --version")
  end
end
