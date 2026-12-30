cask "segue-app" do
  version "0.1.1"
  sha256 "6eda9294eae4b8761bf6d6664553aa5584fc627f1291e74fd3895cd4ed311155"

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
