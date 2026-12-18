cask "vega" do
  version "1.3.0"
  sha256 "6bf8cd3b26335a98b8dd2c08a20c51bac70f21a682ce5a78c964594179b9b18d"

  url "https://github.com/SanderBreivik/Vega/releases/download/v#{version}/Vega-#{version}.zip"
  name "Vega"
  desc "Menu bar app for switching browsers and routing links"
  homepage "https://github.com/SanderBreivik/Vega"

  depends_on macos: :ventura

  app "Vega.app"

  uninstall quit: "app.vega.Vega"

  zap trash: "~/Library/Preferences/app.vega.Vega.plist"
end
