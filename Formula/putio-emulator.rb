class PutioEmulator < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/putio-emulator"
  url "https://github.com/putdotio/putio-emulator/archive/refs/tags/v0.13.0.tar.gz"
  sha256 "e3ad49deef6fbcd8b7779c4f6396a8f23c708cc1bafce27ed3d5129ba6ec3657"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.13.0/putilator-0.13.0-macos-arm64.tar.gz"
      sha256 "dd170fd7d2c5acd5953a4254ab7e23f4d02400f64b2c0a086895d58c2f74f31c"
    end

    depends_on arch: :arm64
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.13.0/putilator-0.13.0-linux-arm64.tar.gz"
      sha256 "f966f0ea607c0a8261a55f9bda4847e8e534d22828ace4c1d2d1a64c625266c7"
    end
    on_intel do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.13.0/putilator-0.13.0-linux-x64.tar.gz"
      sha256 "4076c79085a67746e9c7cadb5d8fb84cb4d075b0828fb96a5ee858183721220a"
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
