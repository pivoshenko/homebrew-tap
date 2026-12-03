class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.14.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.14.0/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "590df3715743e8c16c8ce219ca81d40b3e44af10d5457c57e9f117fef4f523a8"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.14.0/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "4fa0cfccdca258b0ea95be9ebb8b9da38049caaa7b636429a6ac6b16e3022533"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.14.0/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38c2d66a0dde7cd446901908a4aac047b022f0e811028f279e0e09b452969db6"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.14.0/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fce063c960b98d4b298b183ba8051ab0cd3fedc67f3cd0ef1244bc095304844"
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
