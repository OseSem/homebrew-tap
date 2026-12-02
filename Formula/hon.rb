class Hon < Formula
  desc "Read manga in your terminal"
  homepage "https://github.com/OseSem/hon"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/OseSem/hon/releases/download/v0.2.1/hon-aarch64-apple-darwin.tar.xz"
      sha256 "656e1f88e88c1c35a868393b6dd6e9930cbd0421028acb21d0b3bb7b45143b40"
    end
    if Hardware::CPU.intel?
      url "https://github.com/OseSem/hon/releases/download/v0.2.1/hon-x86_64-apple-darwin.tar.xz"
      sha256 "70284189dc0acf22154929ed001e45b8f13be7be0c55b3ee5fae72a5754d314c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/OseSem/hon/releases/download/v0.2.1/hon-aarch64-unknown-linux-musl.tar.xz"
      sha256 "13ce667ba0802b86304bed1793a0c49499fbce4b5994483650ac4da611ff5427"
    end
    if Hardware::CPU.intel?
      url "https://github.com/OseSem/hon/releases/download/v0.2.1/hon-x86_64-unknown-linux-musl.tar.xz"
      sha256 "30c75b10427a26a40e93633e604e9cc0ff8c5c0b7d4f339b684a188577ea62a3"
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
