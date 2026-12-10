class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.16.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.0/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "255e13f93012182e229217bad56f2d2b59b997264988d49364d334fa06af09f0"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.0/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "bc8f0e665b98a34f8482b13d6299f38d95f2b31bb19f7f1e2d534be11620ca86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.0/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31732011ac1dd6962bd0275fa7c3a0e7b7926ed1426030a673c7b71b3093e9ea"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.0/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5cfa4660e1a14908929e03ca94f9783b4d6120972de73bdc827f9f187d3524ab"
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
