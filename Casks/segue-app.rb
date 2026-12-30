cask "segue-app" do
  version "0.1.2"
  sha256 "989a29582776a8a8b54117d237500027a3f384d70e4b9ecedc261e2bbc723a4a"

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
