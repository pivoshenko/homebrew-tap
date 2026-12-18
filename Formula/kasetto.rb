class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.18.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.18.0/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "a0e1081eb193b118dde030605e312febfb180f8b505f08a5c38bc26dcb897bcb"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.18.0/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "14ad2a4d4c2d6efd01e3cf7d1f938442edd48ec528d3815c617ec3a101cb6917"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.18.0/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "804d4a2b5aa2e63647f2e77f77e9782623c5d7f0f9eacb095d62fb9c3362ef2c"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.18.0/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b7a28006902110c2424375ebb2e6124a443df2d76fa36ab8d8b6c6ab4051c5d"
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
