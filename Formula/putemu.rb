class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.4.0/putemu-0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "ba786c91fb41628acb6a7cc11e2c21b3a76ae245b9375ba863f0a7271df01797"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.4.0/putemu-0.4.0-linux-arm64.tar.gz"
      sha256 "f3760008dcf6a52f61129e809bc1968d2f9371b6ed8d6f11c400f692a7a11af1"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.4.0/putemu-0.4.0-linux-x64.tar.gz"
      sha256 "d8f292820ebf26f1aa63316e129928d062ad30ca43c4bc603fbeabfb6983d242"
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
