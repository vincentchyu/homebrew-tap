cask "photools" do
  version "0.0.3"
  sha256 "e73e33cf11b6ded0b78c43a57e3bc990d17b10a88c651f4d631f69893a7fe809"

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
