cask "segue-app" do
  version "0.3.0"
  sha256 "cdc86e522230973256721cc33a2f808058fc7a34ecf920839307b6ca4d94b3e0"

  url "https://github.com/NIH-Industries/segue-apple/releases/download/v#{version}/Segue-#{version}.zip"
  name "Segue"
  desc "Menu bar player for a music collection kept in a bucket or on a web server"
  homepage "https://github.com/NIH-Industries/segue-apple"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Segue.app"

  # It was segue-mac up to 0.3.0.
  uninstall quit: [
    "name.ryall.segue",
    "name.ryall.segue-mac",
  ]

  zap trash: [
    "~/Library/Application Scripts/name.ryall.segue",
    "~/Library/Application Scripts/name.ryall.segue-mac",
    "~/Library/Containers/name.ryall.segue",
    "~/Library/Containers/name.ryall.segue-mac",
  ]
end
