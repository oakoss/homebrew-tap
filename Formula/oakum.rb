class Oakum < Formula
  desc "A polyglot release tool that derives dependent version bumps from the dependency graph"
  homepage "https://github.com/oakoss/oakum"
  version "0.21.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.21.0/oakum-aarch64-apple-darwin.tar.xz"
      sha256 "006c75ba5f773d91e4c85e2ad12523780e7dad1b091477020f3d62acfa77e5af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.21.0/oakum-x86_64-apple-darwin.tar.xz"
      sha256 "81b4facd88336904705974f28e319ee79fc558887b16873e3f4e53e16fc18131"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.21.0/oakum-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "29c713a73db670a3133657a9d255035b8b16a8c90e85f75a35fa4042de4596c9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.21.0/oakum-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dd58791f8790665ae6c52f8736f3f8980cb35957de4b81963e6dd96a3b3f3d73"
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
