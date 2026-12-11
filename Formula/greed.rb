class Greed < Formula
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"
  license "MPL-2.0"

  if OS.mac?
    url "https://github.com/johnae/greed/releases/download/v0.4.5/greed-0.4.5-macos-universal.tar.gz"
    sha256 "3730cc6b99bff2ba06d899d4ef8b55d83c55090ce97bc4cfec58b6bced67958a"
  elsif Hardware::CPU.arm?
    url "https://github.com/johnae/greed/releases/download/v0.4.5/greed-0.4.5-linux-aarch64.tar.gz"
    sha256 "9100c882d1c62f0f4f0ca061f74a9b3862182c1488c84fb9fada26de49cd0c4a"
  else
    url "https://github.com/johnae/greed/releases/download/v0.4.5/greed-0.4.5-linux-x86_64.tar.gz"
    sha256 "01af6649d1cef3dc84c3cca744df652c6a58ef5736f30bf7c7e247ecdc5fd736"
  end

  def install
    bin.install "bin/greed", "bin/greed-mail", "bin/greed-matrix", "bin/greed-mattermost"
    share.install Dir["share/*"] if OS.linux?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/greed --version")
  end
end
