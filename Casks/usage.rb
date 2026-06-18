cask "usage" do
  version "1.0.0"
  sha256 "ec8f3f9eb6109e40d61e4ba49630f6926744173008d504b3b5271d2b1d328324"

  url "https://github.com/Labern/usage/releases/download/v#{version}/Usage-#{version}.zip"
  name "Usage"
  desc "Claude plan usage monitor for the macOS menu bar"
  homepage "https://github.com/Labern/usage"

  app "ClaudeUsageMonitor/Usage.app", target: "Usage.app"

  # Ad-hoc signed; suppress quarantine to avoid Gatekeeper block on first launch
  disable_quarantine true
end
