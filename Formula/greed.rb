class Greed < Formula
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"
  license "MPL-2.0"

  if OS.mac?
    url "https://github.com/johnae/greed/releases/download/v0.6.0/greed-0.6.0-macos-universal.tar.gz"
    sha256 "d3e93bd48198bb6fafa002a0177a291825b0b822cc75a3331e39900c976fde16"
  elsif Hardware::CPU.arm?
    url "https://github.com/johnae/greed/releases/download/v0.6.0/greed-0.6.0-linux-aarch64.tar.gz"
    sha256 "81f06b02ec43854b3bb00f0011d9eca0b2400b2d93ec3d7b1225c598f83507f1"
  else
    url "https://github.com/johnae/greed/releases/download/v0.6.0/greed-0.6.0-linux-x86_64.tar.gz"
    sha256 "a667375b64a963cd00e47d3d564cda597037fe36cd5394b49c73dfb79d6e917b"
  end

  def install
    bin.install "bin/greed", "bin/greed-mail", "bin/greed-matrix", "bin/greed-mattermost",
      "bin/greed-iroh"
    share.install Dir["share/*"] if OS.linux?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/greed --version")
  end
end
