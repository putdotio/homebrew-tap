class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.10.0/putemu-0.10.0-macos-arm64.tar.gz"
  version "0.10.0"
  sha256 "2721b1f2b8c289e12bc1d9962e5645f6532e2f99f3fb83f4d2c799a71326800a"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.10.0/putemu-0.10.0-linux-arm64.tar.gz"
      sha256 "1ea4686754cb8848dec868a6b0ac90ed21693bd04ef4c1f0afb3831c46532472"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.10.0/putemu-0.10.0-linux-x64.tar.gz"
      sha256 "af199200f73609519ad0677e0a244ad82a3d3f87c539e843bcf00308dd4b6fcf"
    end
  end

  def install
    bin.install "putemu"
    prefix.install "LIBRARY-LICENSES.txt", "RUST-LICENSES.html"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/putemu --version")

    port = free_port
    pid = spawn bin/"putemu", "start", "--port", port.to_s
    begin
      list = "http://127.0.0.1:#{port}/v2/files/list?oauth_token=putemu-token"
      assert_match "Films", shell_output("curl -s --retry 9 --retry-connrefused '#{list}'")
    ensure
      Process.kill "TERM", pid
      Process.wait pid
    end
  end
end
