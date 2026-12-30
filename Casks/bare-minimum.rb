cask "bare-minimum" do
  version "0.1.0"
  sha256 "c18fd078cdebdcdc3ee4537f7d50d41c8fbff7c7091a2996b6783b18decaeedd"

  url "https://github.com/NIH-Industries/bare-minimum/releases/download/v#{version}/BareMinimum-#{version}.zip"
  name "Bare Minimum"
  desc "Launcher that opens apps and booksmart bookmarks and locks the screen"
  homepage "https://github.com/NIH-Industries/bare-minimum"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Bare Minimum.app"

  uninstall quit: "com.nih-industries.bare-minimum"

  zap trash: "~/Library/Preferences/com.nih-industries.bare-minimum.plist"
end
