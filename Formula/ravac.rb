class Ravac < Formula
  desc "A fast compiler for the Java programming language, written in Rust"
  homepage "https://github.com/fiken/ravac"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.1/ravac-aarch64-apple-darwin.tar.xz"
      sha256 "a17c0297e5279435665802c4b70bc4f85a340c3f321afa50864d22c4ee1586c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.1/ravac-x86_64-apple-darwin.tar.xz"
      sha256 "c4b1fa2c45fa514ff2442beb001dfb59e7d82e5e1c07f3ad5642fab3b2b06a67"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.1/ravac-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4f631d1fc68c167504a7e3bbacbc00fe908066ff3987ab4aee2768c8a6ed5cbe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.1/ravac-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "05caaf3a67137b1f358ebf023fbf45a95b5f14991a3f16ec7118880e5e939bab"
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
