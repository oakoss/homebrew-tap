class Oakum < Formula
  desc "A polyglot release tool that derives dependent version bumps from the dependency graph"
  homepage "https://github.com/oakoss/oakum"
  version "0.22.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.22.0/oakum-aarch64-apple-darwin.tar.xz"
      sha256 "87ddd6729401f3ed29b08990cc20e0458ad4555733ac64cdd308cb65ab1ae209"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.22.0/oakum-x86_64-apple-darwin.tar.xz"
      sha256 "085eb82ada9514d080dacc3c9c99cc6f703126eca198cbd98d15cfa8ff2e5ba2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.22.0/oakum-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c54ee7cf7af8e063991045811e1a004afa8bbfde07104df1af46bd862b5cb9aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.22.0/oakum-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "218dede23bef620f6dc380dc1b7e8715fe7ff7be704edadef799286cfb74ffe2"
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
