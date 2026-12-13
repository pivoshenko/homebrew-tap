class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.17.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.17.0/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "7eb157f42f8f744f0901e481fabbdd192cda07c1ff4f83a95a0f592174dc07a1"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.17.0/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "fa6d775e4140ffd50ee695d388f09c56b7ff3475ab592c001d5e256910543c69"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.17.0/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d442616f6d2bda4e249ff08cb531d0366a4992e51239bd22c21ce09db1ed81bb"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.17.0/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "042f585537e6c6ea7112d2469cd04dadaaf1acb74bef101daaad2dbad4457ddd"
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
