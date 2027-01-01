class PutioEmulator < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/putio-emulator"
  url "https://github.com/putdotio/putio-emulator/archive/refs/tags/v0.14.0.tar.gz"
  sha256 "194c7a2175bec03330e292a3f2cadd95768f1164393424cebf9d4e144f23b173"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.14.0/putilator-0.14.0-macos-arm64.tar.gz"
      sha256 "4b4194b2344732e21910f9df14557fc64fac4569187cb56ea038ca051073a33b"
    end

    depends_on arch: :arm64
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.14.0/putilator-0.14.0-linux-arm64.tar.gz"
      sha256 "bd240f0827df82cdb3393cd483cb3f4bfbbef2628a35ca1c6b280698f448218f"
    end
    on_intel do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.14.0/putilator-0.14.0-linux-x64.tar.gz"
      sha256 "6835acd810fb77e722cb682a95ca1ff77f7fb693b42d84abc55c783bf942c902"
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
