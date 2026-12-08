class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.15.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.15.0/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "3aa5145def3e242daf3b2371c0a42751e86c1b295401b89279381bc6e6a2b3f9"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.15.0/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "ad5e6a04088e0d39b4a69b28557d090411680ba761c950f97b763c68cb5ae26e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.15.0/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0cd891e11e0478a636baa5a6894a1b91dc191682a6ab949a4c568ed1e0db8943"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.15.0/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "384da7e978a1ec173777386ad0e815da25a80f52758e6cdb463a027e9425f17d"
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
