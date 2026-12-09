cask "vega" do
  version "1.2.0"
  sha256 "cb71ea45d445db75b5f80f6156a5a6c41f6027791e983c85152ed87f9b92be82"

  url "https://github.com/SanderBreivik/Vega/releases/download/v#{version}/Vega-#{version}.zip"
  name "Vega"
  desc "Menu bar app that picks which browser opens your links"
  homepage "https://github.com/SanderBreivik/Vega"

  depends_on macos: :ventura

  app "Vega.app"

  # Vega is ad-hoc signed and not notarized, so remove the quarantine flag that would
  # otherwise make Gatekeeper block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vega.app"]
  end

  zap trash: "~/Library/Preferences/app.vega.Vega.plist"
end
