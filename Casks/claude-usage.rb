cask "claude-usage" do
  version "1.0.0,ae7de90"
  sha256 "18d1047702cee8ba4402ae0236568c292796e8d50df4c0113b2a487438acc090"

  url "https://paradoxica.co.uk/usage/download/Usage-#{version.csv.first}-mac.dmg"
  name "Usage"
  desc "Claude plan usage monitor for the macOS menu bar"
  homepage "https://paradoxica.co.uk/usage/"

  depends_on arch: :arm64

  app "Usage.app"
end
