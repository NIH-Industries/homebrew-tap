class VeryNormal < Formula
  desc "A terminal typing tutor that makes a keyboard layout from your own typing and moves you to it from the layout you type on now, a few keys at a time"
  homepage "https://github.com/NIH-Industries/very-normal"
  version "0.9.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.9.0/very-normal-aarch64-apple-darwin.tar.xz"
      sha256 "1dd1f636728ed63e5968c0fb1bf7906efdf77af159b8db49220290b5a94bbf4d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.9.0/very-normal-x86_64-apple-darwin.tar.xz"
      sha256 "3978bba1f2709bfcdf19194a3cdb2c28e6b7ab14925a65359b8997fdab1bb506"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.9.0/very-normal-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d8fe670dfa693134af284f26e984e9746b8bf9fc67514cb13d58db07fadcc77e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NIH-Industries/very-normal/releases/download/v0.9.0/very-normal-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "05ac9a46d68b9b89ca90e55f4ac9825bd017cb662705615755d679a9f4492e9a"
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
