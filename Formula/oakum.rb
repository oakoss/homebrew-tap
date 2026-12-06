class Oakum < Formula
  desc "A polyglot release tool that derives dependent version bumps from the dependency graph"
  homepage "https://github.com/oakoss/oakum"
  version "0.16.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.16.0/oakum-aarch64-apple-darwin.tar.xz"
      sha256 "4188eb0f101cceee7d27d82f7e5d6aec543c9fbf58c2cf1d136958a0a17acd24"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.16.0/oakum-x86_64-apple-darwin.tar.xz"
      sha256 "24619b3ca29b250159df92e1740675c589f660c801d7498cdc8df7a0659a3ce8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.16.0/oakum-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f553b934a256891c333713ed4478102a3665c7bd9de4e6c1c30866b424914923"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.16.0/oakum-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f3deb8166b05bd5420e59d620d560152392cc352f7695be78942079e167e3cab"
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
