cask "greed-app" do
  version "0.5.0"
  sha256 "dddc0ccdc464cf9a2b097aacd3af2fb2596a6a94833690d90ebbe3de5c14fa31"

  url "https://github.com/johnae/greed/releases/download/v0.5.0/greed-#{version}-macos.zip"
  name "Greed"
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"

  depends_on macos: ">= :big_sur"

  app "Greed.app"
end
