cask "greed-app" do
  version "0.4.4"
  sha256 "0b69b2de19a026fbb48bd90ac95bf936abef58a6d52365e4da973585d9fbb8fa"

  url "https://github.com/johnae/greed/releases/download/v0.4.4/greed-#{version}-macos.zip"
  name "Greed"
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"

  depends_on macos: ">= :big_sur"

  app "Greed.app"
end
