class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.16.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.16.0/effigy-aarch64-apple-darwin"
      sha256 "2f29341f9e991cd27c74665457ab5b4ac96378b743cb34f47ac69464c289507c"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.16.0/effigy-x86_64-apple-darwin"
      sha256 "43f93c17c5a34b9af4891de13e908c9f8ee39dac587e98159d63211bfd1f1b02"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.16.0/effigy-x86_64-unknown-linux-gnu"
      sha256 "a493335621ede89b1b4b718d2ce65b1b56e7f620556b72daac2e227462422f1e"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.16.0/effigy-aarch64-unknown-linux-gnu"
      sha256 "8951d6ed229502ba8d2ad8a894bc8faf90a21b52bdf73829c58af3ad7bd3f5cd"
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
