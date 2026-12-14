class Ravac < Formula
  desc "A fast compiler for the Java programming language, written in Rust"
  homepage "https://github.com/fiken/ravac"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.2/ravac-aarch64-apple-darwin.tar.xz"
      sha256 "6fcbfeda8658d285a5f03dbe9df1d38803783fcbf6a6be14d974106cdbc19874"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.2/ravac-x86_64-apple-darwin.tar.xz"
      sha256 "fa9e3e4206cb76be2668ff3110292e081fc4b4d8561e192054c73ec85be272b3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.2/ravac-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "71cfe43b6a18f3508ede1bdb3c5e5c1600c4a84db33bbbc62907bd421ade9812"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.2/ravac-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1b1d6458122f327046e1f10aa4c3f3fc96d89fad9e1b196427d696ba53b7ef96"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "ravac"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ravac"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ravac"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ravac"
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
