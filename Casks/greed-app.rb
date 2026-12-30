cask "greed-app" do
  version "0.6.0"
  sha256 "e5d7e6f863d077b378abd930faaae2e3c739536ce3671cebe5eb04f57e8a876d"

  url "https://github.com/johnae/greed/releases/download/v0.6.0/greed-#{version}-macos.zip"
  name "Greed"
  desc "Fast, extensible modal editor with agents as first-class clients"
  homepage "https://github.com/johnae/greed"

  depends_on macos: ">= :big_sur"

  app "Greed.app"
end
