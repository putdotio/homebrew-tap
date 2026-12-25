class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.3/putemu-0.1.3-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "68167e447c0cd1b5db169666f1fa267c66bd5803f5fa56c4eb5d8cfac40e85a6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.3/putemu-0.1.3-linux-arm64.tar.gz"
      sha256 "eef5b1e84761307f7fd3d34618b061da044dc8923a08d913d6dadb36e9ac65ee"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.3/putemu-0.1.3-linux-x64.tar.gz"
      sha256 "eae912d25445113841ee3bbd04c5c0e86223121cf3885a5dbc187994580b28cc"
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
