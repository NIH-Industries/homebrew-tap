class VeryNormal < Formula
  desc "A terminal typing tutor that makes a keyboard layout from your own typing and moves you to it from the layout you type on now, a few keys at a time"
  homepage "https://github.com/NIH-Industries/very-normal"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.8.0/very-normal-aarch64-apple-darwin.tar.xz"
      sha256 "ab8e8cc17f45d40a62ea451c5abe0f741ac2014e72391b4ba4e9b61db3ef1792"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.8.0/very-normal-x86_64-apple-darwin.tar.xz"
      sha256 "6e9091a2c1771c36c50b76e22eaedebbb6e805cc71265d21dc46977b6b907815"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.8.0/very-normal-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2c97ece906b6635a133da7cba8000ed8c88dee3ccb0dc88d81e8c102ab91a2ec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.8.0/very-normal-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7a72b980dd5710e3204c70c8fc0bf4be75eb8e0f26f93306b493a2a8fe29545d"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "very-normal"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "very-normal"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "very-normal"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "very-normal"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
