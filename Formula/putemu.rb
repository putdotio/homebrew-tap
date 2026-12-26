class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.5/putemu-0.1.5-macos-arm64.tar.gz"
  version "0.1.5"
  sha256 "2b5d5f858f88db1867f3039ef4de219d312e49a86e9f72b828d1cbf677da1657"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.5/putemu-0.1.5-linux-arm64.tar.gz"
      sha256 "82e55f2da60d4af449a7e631d88b9c5692b71a964261af79e9fc6b72a8017f8f"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.5/putemu-0.1.5-linux-x64.tar.gz"
      sha256 "a34ec83b82dc1d863ddb871b0ef1ef5be77b4410b4a44ccbcf68c46b4b43290e"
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
