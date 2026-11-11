cask "blitztext" do
  version "1.9.1"
  sha256 "95603978378ebe13e9bcdade8fa13233cbf6b6a253d5a28fe84463e1ddb98a4d"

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
