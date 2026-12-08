class Oakum < Formula
  desc "A polyglot release tool that derives dependent version bumps from the dependency graph"
  homepage "https://github.com/oakoss/oakum"
  version "0.20.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.20.0/oakum-aarch64-apple-darwin.tar.xz"
      sha256 "6cfa65dd2989c5041cfaff20f320521b32d3b75b216dae7f202b9eabb2001614"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.20.0/oakum-x86_64-apple-darwin.tar.xz"
      sha256 "5d5c789465583327a74fcf705634f466e97bc300ccd236467a85be84975f8e82"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.20.0/oakum-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "489556502ffcfec2b03d540c209c474425f1a0e133b1bd635286505e90295584"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.20.0/oakum-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "329ad3e9798f89a8ad84b457255fa9493d96323542ae0e28f799a7f50d4453c9"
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
