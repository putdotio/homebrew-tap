class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.0/putemu-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "56acd49d2a69d210b7ef80681079461a73fe752d08d0f87a1adc6c662221bca9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.0/putemu-0.1.0-linux-arm64.tar.gz"
      sha256 "8b7e901ec2a6e7cca6dcc75528dfdc638ae740956d1a49b44f3238324024f207"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.0/putemu-0.1.0-linux-x64.tar.gz"
      sha256 "e7e90d1962526f5d853466a473658400e4e5fb427f5232a1152e7cdd00419c7c"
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
