class PutioEmulator < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/putio-emulator"
  url "https://github.com/putdotio/putio-emulator/archive/refs/tags/v0.14.1.tar.gz"
  sha256 "a4b05d5935296d59a438fddd8d2c3a8e78ccdde7e18e49bd2d99ccda229e55dd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.14.1/putilator-0.14.1-macos-arm64.tar.gz"
      sha256 "70ad5d2b6ec15eb4ab0243e963506ee85db294027669c1a943a1e391f2de9c8f"
    end

    depends_on arch: :arm64
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.14.1/putilator-0.14.1-linux-arm64.tar.gz"
      sha256 "d1e2a63b65263abce80987da5fbd52f0a91b0e7e09f0921d3f1987263dc20c8a"
    end
    on_intel do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.14.1/putilator-0.14.1-linux-x64.tar.gz"
      sha256 "b35493a1e0b7be761a63ee682d6d7b1b9fe18a36c7788afe124c68e729acbd3b"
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
