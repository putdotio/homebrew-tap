class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.9.0/putemu-0.9.0-macos-arm64.tar.gz"
  version "0.9.0"
  sha256 "ef731a7972843fec97266cff36be710dd9ced75d883b50ba32a6b547a1ea8154"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.9.0/putemu-0.9.0-linux-arm64.tar.gz"
      sha256 "020e75351fe12460620f89cb30549cdc3a48cffe4bf53f8dd0327f3e07388536"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.9.0/putemu-0.9.0-linux-x64.tar.gz"
      sha256 "b6cdcbe289f56d6967f520b9314e742cad673e61fe211854f9550d3a319cbf81"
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
