class Ravac < Formula
  desc "A fast compiler for the Java programming language, written in Rust"
  homepage "https://github.com/fiken/ravac"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.0/ravac-aarch64-apple-darwin.tar.xz"
      sha256 "1789e9087d0271ad9adaff3e186262c9f666f3a5ec84d1aad45768c643ae2133"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.0/ravac-x86_64-apple-darwin.tar.xz"
      sha256 "7a11a8da0793af19ddd61bbfb16ee75a71f9e74dea8d11a037976bd733af4206"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.0/ravac-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "716fcab43892ab579456e99d144ba3b438ddcd4fbc971e6f4e1583af6f8e4976"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.0/ravac-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0dfc1859e3ed2cd8b53f4e5323008373a4789c6f98acd918f37ac7434897ea8d"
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
