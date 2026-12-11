cask "greed-app" do
  version "0.4.5"
  sha256 "a5bfe5658f022802a21c8f0f20925f6ff0c12777d8119e23bc9154d7dbaa0245"

  url "https://github.com/johnae/greed/releases/download/v0.4.5/greed-#{version}-macos.zip"
  name "Greed"
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"

  depends_on macos: ">= :big_sur"

  app "Greed.app"
end
