cask "vega" do
  version "1.3.2"
  sha256 "dbe8248e6c87b29671ac7c642b8b2cda55749202989f475655db79fd3ad4a514"

  url "https://github.com/SanderBreivik/Vega/releases/download/v#{version}/Vega-#{version}.zip"
  name "Vega"
  desc "Menu bar app for switching browsers and routing links"
  homepage "https://github.com/SanderBreivik/Vega"

  depends_on macos: :ventura

  app "Vega.app"

  uninstall quit: "app.vega.Vega"

  zap trash: "~/Library/Preferences/app.vega.Vega.plist"
end
