class Segue < Formula
  desc "Gets a music collection ready for the Segue apps, and plays it with crossfades"
  homepage "https://github.com/NIH-Industries/segue"
  url "https://github.com/NIH-Industries/segue/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "81d9254ced49b2151e65df8c5501a54c2e56f8c7d0bff8a6ac6be175dc5feece"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "rclone"
  depends_on "ruby"

  uses_from_macos "sqlite"

  resource "mini_portile2" do
    url "https://rubygems.org/gems/mini_portile2-2.8.9.gem"
    sha256 "0cd7c7f824e010c072e33f68bc02d85a00aeb6fce05bb4819c03dfd3c140c289"
  end

  resource "rainbow" do
    url "https://rubygems.org/gems/rainbow-3.1.1.gem"
    sha256 "039491aa3a89f42efa1d6dec2fc4e62ede96eb6acd95e52f1ad581182b79bc6a"
  end

  resource "rexml" do
    url "https://rubygems.org/gems/rexml-3.5.3.gem"
    sha256 "ba00c7031849b0b8a9f5d950da713c806fef2aee7e74e8f44f1320d9b261d510"
  end

  resource "rqrcode_core" do
    url "https://rubygems.org/gems/rqrcode_core-2.1.0.gem"
    sha256 "f303b85df89c1b8fc5ee8dc19808c9dc4330e6329b660d99d4a8cbb36ca13051"
  end

  resource "sqlite3" do
    url "https://rubygems.org/gems/sqlite3-2.12.0.gem"
    sha256 "7ab9cba9abd35ad1348d0c7f873041f2a7867c1f46dda295218556e75063207c"
  end

  def install
    ENV["GEM_HOME"] = libexec/"gems"
    ENV["GEM_PATH"] = libexec/"gems"
    gem = formula_opt_bin("ruby")/"gem"
    resources.each do |r|
      arguments = ["--no-document", "--ignore-dependencies", "--install-dir", libexec/"gems"]
      # The sqlite that is already here, rather than one it would download.
      arguments += ["--", "--enable-system-libraries"] if r.name == "sqlite3"
      system gem, "install", r.cached_download, *arguments
    end
    libexec.install "exe", "lib"
    (bin/"segue").write <<~SH
      #!/bin/sh
      export GEM_PATH="#{libexec}/gems"
      exec "#{formula_opt_bin("ruby")}/ruby" "#{libexec}/exe/segue" "$@"
    SH
  end

  def caveats
    <<~EOS
      Playing music in the terminal needs mpv as well:
        brew install mpv
    EOS
  end

  test do
    ENV["SEGUE_HOME"] = testpath/"home"
    (testpath/"music").mkpath
    system formula_opt_bin("ffmpeg")/"ffmpeg", "-f", "lavfi", "-i", "sine=duration=1", testpath/"music/one.mp3"
    assert_match "1 tracks indexed", shell_output("#{bin}/segue scan #{testpath}/music")
    system bin/"segue", "publish"
    assert_path_exists testpath/"music/.segue/manifest.json"
  end
end
