class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.8.0/putemu-0.8.0-macos-arm64.tar.gz"
  version "0.8.0"
  sha256 "5bcfafdbf3976f3466e55a1f3f0ea1e5da855f3b41fcdd4fa0f02196effa324c"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.8.0/putemu-0.8.0-linux-arm64.tar.gz"
      sha256 "547796ef62f773857cb228d1c0fb7f75be31842a756f2246a261b1e9b36a19c8"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.8.0/putemu-0.8.0-linux-x64.tar.gz"
      sha256 "97a048382b8640c1dbd41db0f230de3e35fb6e04a15a0b48f7a83a1882ad12e1"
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
