class Oakum < Formula
  desc "A polyglot release tool that derives dependent version bumps from the dependency graph"
  homepage "https://github.com/oakoss/oakum"
  version "0.18.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.18.0/oakum-aarch64-apple-darwin.tar.xz"
      sha256 "0fea9597ac2e0ea97af34d7d52601cca6979a8cc660fb32168a291a3386dbdff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.18.0/oakum-x86_64-apple-darwin.tar.xz"
      sha256 "aae1582f64a5a8afb72ac191b3ab53445bdb3e843649ea7a884976f422989275"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.18.0/oakum-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "74641086535bf97ab8a45bcf8b9c5e5445780684857ef020c84ffd897c556789"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.18.0/oakum-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cf2c10bef8a6a199aa3528a2304aa0bb72ab85ddd55ecd7322bc3537ace8be8d"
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
