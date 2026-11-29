class Greed < Formula
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"
  license "MPL-2.0"

  if OS.mac?
    url "https://github.com/johnae/greed/releases/download/v0.4.4/greed-0.4.4-macos-universal.tar.gz"
    sha256 "82b95498efa62f10403dd94907b82403fb8ddac8a9875cb42aadec9762b494a3"
  elsif Hardware::CPU.arm?
    url "https://github.com/johnae/greed/releases/download/v0.4.4/greed-0.4.4-linux-aarch64.tar.gz"
    sha256 "7bfcf325b78ac68dca58c1ff80a25f618cd0646c1028e5dbf8066d0049a7b619"
  else
    url "https://github.com/johnae/greed/releases/download/v0.4.4/greed-0.4.4-linux-x86_64.tar.gz"
    sha256 "c5aeeb673a49b106c0673b995fff5a3d1362f0429c6262faeaefe20c7aeda2ef"
  end

  def install
    bin.install "bin/greed", "bin/greed-mail", "bin/greed-matrix", "bin/greed-mattermost"
    share.install Dir["share/*"] if OS.linux?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/greed --version")
  end
end
