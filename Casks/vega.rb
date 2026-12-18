cask "vega" do
  version "1.3.1"
  sha256 "4d5254c2f6f915e10bf72cfa57d181488bb9785ca84eaaf37eb966624fdbae4b"

  url "https://github.com/SanderBreivik/Vega/releases/download/v#{version}/Vega-#{version}.zip"
  name "Vega"
  desc "Menu bar app for switching browsers and routing links"
  homepage "https://github.com/SanderBreivik/Vega"

  depends_on macos: :ventura

  app "Vega.app"

  uninstall quit: "app.vega.Vega"

  zap trash: "~/Library/Preferences/app.vega.Vega.plist"
end
