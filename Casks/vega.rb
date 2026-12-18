cask "vega" do
  version "1.3.3"
  sha256 "0a93dd8cd600cb6ea3ca17a9716d34d75b4cfd7965c7b2f6f6a6ee6d25b545b4"

  url "https://github.com/SanderBreivik/Vega/releases/download/v#{version}/Vega-#{version}.zip"
  name "Vega"
  desc "Menu bar app for switching browsers and routing links"
  homepage "https://github.com/SanderBreivik/Vega"

  depends_on macos: :ventura

  app "Vega.app"

  uninstall quit: "app.vega.Vega"

  zap trash: "~/Library/Preferences/app.vega.Vega.plist"
end
