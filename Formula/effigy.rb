class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.17.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.17.0/effigy-aarch64-apple-darwin"
      sha256 "6165e816735fe3411ac9356feec5dac4f6743d66e692e0a42bc5619f2ee2b70a"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.17.0/effigy-x86_64-apple-darwin"
      sha256 "4163429a8c851a04a4fe96d0e75f9e70af7f8eddc0f5e0313e3228040b8470bc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.17.0/effigy-x86_64-unknown-linux-gnu"
      sha256 "798be1efe2e7737ba541dce49fc72ed29afcd064364c44f8f1aed4e762e1d7e1"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.17.0/effigy-aarch64-unknown-linux-gnu"
      sha256 "2e49ea35a71d7e0084c2386e1425ff31e2a8d035d51de898d829001e1546d897"
    end
  end

  def install
    binary = stable.url.split("/").last
    bin.install binary => "effigy"
  end

  test do
    assert_match "effigy", shell_output("#{bin}/effigy --help")
  end
end
