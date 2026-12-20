class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.20.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.20.0/effigy-aarch64-apple-darwin"
      sha256 "67f00deab25a63da6090c65e21395344ccf2e05c930e20602d3f06c5f9de2c1a"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.20.0/effigy-x86_64-apple-darwin"
      sha256 "4bd8a02fbab9325d6e73a768e5fd12b2ffc66a57c74c2548ac94de6cf02fb98e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.20.0/effigy-x86_64-unknown-linux-gnu"
      sha256 "a12058bf6d35c5774a7ac5b181c71f29f3a85d3dc661d305612fa4e7ecc0e1f4"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.20.0/effigy-aarch64-unknown-linux-gnu"
      sha256 "0260eaddc658760fe4f9eeb57f1faa9c777bb689589226f0a868bf1f7b46979c"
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
