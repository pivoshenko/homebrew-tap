class Kasetto < Formula
  desc "A declarative AI agent environment manager, written in Rust."
  homepage "https://github.com/pivoshenko/kasetto"
  version "3.16.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.1/kasetto-aarch64-apple-darwin.tar.gz"
      sha256 "56f69502a93de45e4f8e5d186577392029bd69a77edd98b6431a216f4208ad31"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.1/kasetto-x86_64-apple-darwin.tar.gz"
      sha256 "4a2517553772fe76e25c49f466e6bfa6e2f15e338bcc243c74ae79ec7dc987e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.1/kasetto-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88cdd396379f7522787bede7ca38db024b7e421c36409da08cd27ca4e67e8a36"
    else
      url "https://github.com/pivoshenko/kasetto/releases/download/v3.16.1/kasetto-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d6e8b8c9254d29e6e408bf0d57a4ba316e6d84de9e40036849b8b2a327119d5"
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
