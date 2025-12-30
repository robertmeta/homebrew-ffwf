cask "ffwf" do
  version "1.1.1"
  sha256 "5cf00a1f1146dfef2e9ac9d5d62efc9f5f17bf1c95e389392c98de2387e7b3de"

  url "https://github.com/intelligrit/ffwf/releases/download/v#{version}/FFWF-#{version}.dmg"
  name "FFWF"
  desc "Fast Fuzzy Window Finder - macOS menu bar app for switching windows"
  homepage "https://intelligrit.com/labs/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "FFWF.app"

  zap trash: [
    "~/Library/Preferences/com.robertmeta.FFWF.plist",
  ]
end
