class Oakum < Formula
  desc "A polyglot release tool that derives dependent version bumps from the dependency graph"
  homepage "https://github.com/oakoss/oakum"
  version "0.17.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.17.0/oakum-aarch64-apple-darwin.tar.xz"
      sha256 "3ab7f91b8194ac400f57aecb22dd93a4a57fa6e3b35932535614bcb39377552c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.17.0/oakum-x86_64-apple-darwin.tar.xz"
      sha256 "09045bd31e2f18ddf7487e176cca10811d594626acbb593993267c76da3f71fb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oakoss/oakum/releases/download/v0.17.0/oakum-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "453cceea15a1416faa2be1d82ed03bdb94b76b9304d92fcba66c632c58785158"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oakoss/oakum/releases/download/v0.17.0/oakum-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "958d945044e3efb439d3bdcf2711273f3c392570523d4eec529bdb4c774bc0d7"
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
