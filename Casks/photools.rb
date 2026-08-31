cask "photools" do
  version "0.0.3"
  sha256 "ca4b95ca92f8c955d9a82bbd185d2dfc89b0ffdbcb3d5ac106b7b59fd35a87c2"

  url "https://github.com/vincentchyu/photools/releases/download/v0.0.3/photools-macOS.dmg"
  name "photools"
  desc "Turn GPX tracks into GPS-tagged, location-aware photo libraries with offline geocoding"
  homepage "https://github.com/vincentchyu/photools"

  depends_on formula: "exiftool"

  app "PhotoolsApp.app"
  binary "#{appdir}/PhotoolsApp.app/Contents/MacOS/photools"

  zap trash: [
    "~/.config/photools",
    "~/.logs/photools",
  ]
end
