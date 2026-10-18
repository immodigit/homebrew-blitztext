cask "blitztext" do
  version "1.8.0"
  sha256 "d88d57f702be53de8698371f56497617f62ceb6515633485acccda9a50e25f03"

  url "https://github.com/immodigit/blitztext-app/releases/download/v#{version}/Blitztext-#{version}.dmg"
  name "Blitztext"
  desc "Menüleisten-App für Sprache-zu-Text: Diktat, Umformen und Emojis"
  homepage "https://github.com/immodigit/blitztext-app"

  # Neuere Versionen ermittelt Homebrew über die GitHub-Releases.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Blitztext.app"

  uninstall quit: "app.blitztext.mac"

  # Beim `brew uninstall --zap` auch die lokalen Daten (inkl. Transkript-Verlauf) entfernen.
  zap trash: [
    "~/Library/Application Support/Blitztext",
    "~/Library/Preferences/app.blitztext.mac.plist",
    "~/Library/Saved Application State/app.blitztext.mac.savedState",
  ]
end
