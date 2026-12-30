cask "segue-app" do
  version "0.1.0"
  sha256 "7411f807928523ddb558315d95a4772980077a1ac22c0bcfa14135ef38c96e0c"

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

  uninstall quit: "name.ryall.segue-mac"

  zap trash: [
    "~/Library/Application Scripts/name.ryall.segue-mac",
    "~/Library/Containers/name.ryall.segue-mac",
  ]
end
