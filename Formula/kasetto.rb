class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.13.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.13.3/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "984b77aef35df9c8d430ee97652bb295ad4ab46e457e344af026d85775417b68"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.13.3/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "97f71e68ad7c8dde53db99afc190de1498bf9eaf3e57fa1031199b1d07403f81"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.13.3/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "939502dd25fdd3034a6aa47044dac99db5cd8ff005bafd2f38671d183f6637ef"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.13.3/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38a3e4541f88205477787277d6bf4b9f0bb89024c4b13ce1d968812ada5630d2"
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
