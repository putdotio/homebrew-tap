class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.1/putemu-0.1.1-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "de29b33ee953e93bb8329b34079a9ef63755a8f296dd49ac8a6c4c4c5b81b4c3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.1/putemu-0.1.1-linux-arm64.tar.gz"
      sha256 "92cdbfdbb3014025f265365c92f4e605f676fb0721b15b6ad01da278eba025b8"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.1/putemu-0.1.1-linux-x64.tar.gz"
      sha256 "9f05b848c4ed2af9c7075401c06bcbcbb11afe53fa973a06cf1f2df425326a97"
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
