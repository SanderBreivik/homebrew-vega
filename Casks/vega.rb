cask "vega" do
  version "1.1.0"
  sha256 "4f328bcacce963da75d1bae4e01969c874f09abad28a4285c8d1195410a3a87a"

  url "https://github.com/SanderBreivik/Vega/releases/download/v#{version}/Vega-#{version}.zip"
  name "Vega"
  desc "Menu bar app that picks which browser opens your links"
  homepage "https://github.com/SanderBreivik/Vega"

  depends_on macos: ">= :ventura"

  app "Vega.app"

  # Vega is ad-hoc signed and not notarized, so remove the quarantine flag that would
  # otherwise make Gatekeeper block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Vega.app"]
  end

  zap trash: "~/Library/Preferences/app.vega.Vega.plist"
end
