class Bindfinder < Formula
  desc "Terminal command palette and cheatsheet browser for commands, keybindings, and shell workflows"
  homepage "https://github.com/younesehb/bindfinder"
  license "MIT"
  version "0.1.21"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/younesehb/bindfinder/releases/download/v#{version}/bindfinder-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "63b8c23965c7e773f484a1018b4fa70c1d710dfdefaf12fe8f3063ac546bb4be"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/younesehb/bindfinder/releases/download/v#{version}/bindfinder-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9dbb328144c377855bc9d5fcbfe51a8f6e96d16739c9c7b4e951114387d2b461"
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
