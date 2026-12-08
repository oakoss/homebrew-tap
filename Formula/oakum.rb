class Oakum < Formula
  desc "A polyglot release tool that derives dependent version bumps from the dependency graph"
  homepage "https://github.com/oakoss/oakum"
  version "0.19.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.19.0/oakum-aarch64-apple-darwin.tar.xz"
      sha256 "ff431367deab4f08b74cef1d59fb33832b85360e0282965434da79bfcc2ccd97"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.19.0/oakum-x86_64-apple-darwin.tar.xz"
      sha256 "05c2901f18ac127db5084d65bfe9b0ccef0bd45fd9c593ccc07a0f123d770712"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.19.0/oakum-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "34581ec829a3dbc85bdf83cc9f9309e69856fca56aa6d6b6f60640b542740196"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.19.0/oakum-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "920be7f70289365ed89f367db843a6da9e45e109c4863e0e2185e2c303af5803"
    end
  end
  license "MIT"

  def install
    bin.install "oakum"

    # Homebrew installs these itself.
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # schema.json, for a `#:schema` line that points at the install.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oakum --version")
  end
end
