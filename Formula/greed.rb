class Greed < Formula
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"
  license "MPL-2.0"

  if OS.mac?
    url "https://github.com/johnae/greed/releases/download/v0.5.0/greed-0.5.0-macos-universal.tar.gz"
    sha256 "b600127a7519c3ffb61b932ab30a879cdc3145447e517bc7ee7f9d318037b8cb"
  elsif Hardware::CPU.arm?
    url "https://github.com/johnae/greed/releases/download/v0.5.0/greed-0.5.0-linux-aarch64.tar.gz"
    sha256 "b715debc12d18d9a10c5e417fd4f12f197fa4e3e1c8e9cb10eab08f531d70790"
  else
    url "https://github.com/johnae/greed/releases/download/v0.5.0/greed-0.5.0-linux-x86_64.tar.gz"
    sha256 "7980502511610ac2555fb8c4c5bffa6641d9530bdf332b0ab4c9ef6fd2964329"
  end

  def install
    bin.install "bin/greed", "bin/greed-mail", "bin/greed-matrix", "bin/greed-mattermost"
    share.install Dir["share/*"] if OS.linux?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/greed --version")
  end
end
