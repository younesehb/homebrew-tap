class Bindfinder < Formula
  desc "Terminal command palette and cheatsheet browser for commands, keybindings, and shell workflows"
  homepage "https://github.com/younesehb/bindfinder"
  license "MIT"
  version "0.1.20"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/younesehb/bindfinder/releases/download/v#{version}/bindfinder-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "cef1dfca460402bf627de4041f24b991f1f0b8012d0406a5f9a67f8d8e1710ca"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/younesehb/bindfinder/releases/download/v#{version}/bindfinder-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eca26e5aec40000f77a52f55e93b30367d1cd5a95c9fbf58be5c5a70cc43eec8"
    end
  end

  def install
    bin.install "bindfinder"
    man1.install "man/man1/bindfinder.1"
  end

  test do
    assert_match "bindfinder", shell_output("#{bin}/bindfinder --help")
  end
end
