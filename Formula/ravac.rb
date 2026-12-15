class Ravac < Formula
  desc "A fast compiler for the Java programming language, written in Rust"
  homepage "https://github.com/fiken/ravac"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.3/ravac-aarch64-apple-darwin.tar.xz"
      sha256 "925f009a8c97f75a9a722e89b2b8c80abcfbd2843fcc1de8b6235d21ba5411bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.3/ravac-x86_64-apple-darwin.tar.xz"
      sha256 "26d11b5606dfa266c15942b8e06f1910e3c592ffe0345594d033be181f361ddb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/fiken/ravac/releases/download/v0.1.3/ravac-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aaca903f2ea58c53167cbd5e6b4c7068e1b7eea0f0c6d8bac9ed3e1129d0845f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fiken/ravac/releases/download/v0.1.3/ravac-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3006f7da5944ae81094f77e74b3f0f3e460386d0e2777745dd3640a56d0c28a6"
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
