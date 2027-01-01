class PutioEmulator < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/putio-emulator"
  url "https://github.com/putdotio/putio-emulator/archive/refs/tags/v0.12.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.12.0/putilator-0.12.0-macos-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    depends_on arch: :arm64
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.12.0/putilator-0.12.0-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.12.0/putilator-0.12.0-linux-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "putilator"
    prefix.install "LIBRARY-LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/putilator --version")

    port = free_port
    pid = spawn bin/"putilator", "start", "--port", port.to_s
    begin
      list = "http://127.0.0.1:#{port}/v2/files/list?oauth_token=putilator-token"
      assert_match "Films", shell_output("curl -s --retry 9 --retry-connrefused '#{list}'")
    ensure
      Process.kill "TERM", pid
      Process.wait pid
    end
  end
end
