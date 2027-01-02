cask "segue-app" do
  version "0.2.0"
  sha256 "415c64465c7d782c87bcdb398fdd4d93562da56545cc087fe1e8e5d5c4168fef"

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
