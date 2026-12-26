cask "claude-usage" do
  version "1.0.1,49b42e4"
  sha256 "7920f064aed0841954c8acacaaaa0b83b932049fe95d744aba7214a5efb15787"

  url "https://paradoxica.co.uk/usage/download/Usage-#{version.csv.first}-mac.dmg"
  name "Usage"
  desc "Claude plan usage monitor for the macOS menu bar"
  homepage "https://paradoxica.co.uk/usage/"

  depends_on macos: :ventura

  app "Usage.app"
end
