class Hon < Formula
  desc "Read manga in your terminal"
  homepage "https://github.com/OseSem/hon"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/OseSem/hon/releases/download/v0.2.0/hon-aarch64-apple-darwin.tar.xz"
      sha256 "0c5b545875718a69435bd64372ea373e12f4df771eec5d21642c8e90c8e90395"
    end
    if Hardware::CPU.intel?
      url "https://github.com/OseSem/hon/releases/download/v0.2.0/hon-x86_64-apple-darwin.tar.xz"
      sha256 "3d4438ac127a62a6b9689d35090206d72c9681515f14ec6880dfaea1e9ab1423"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/OseSem/hon/releases/download/v0.2.0/hon-aarch64-unknown-linux-musl.tar.xz"
      sha256 "bf510b4d3071be30f215b54a3083e6efcc1adfdfb87ab562b11e2647bc48551b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/OseSem/hon/releases/download/v0.2.0/hon-x86_64-unknown-linux-musl.tar.xz"
      sha256 "3326186cedae40af91c6918ed8a5339e12c26018376558d3f0d9e16984256300"
    end
  end
  license "GPL-3.0-only"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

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
      bin.install "hon"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "hon"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "hon"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "hon"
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
