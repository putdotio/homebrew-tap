class PutioEmulator < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/putio-emulator"
  url "https://github.com/putdotio/putio-emulator/archive/refs/tags/v0.15.0.tar.gz"
  sha256 "0b137fc4b3b7c37791ef48c6fcb00a07a0ef6c8b126bb8cb0ab46fb8dcfb3c2e"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.15.0/putilator-0.15.0-macos-arm64.tar.gz"
      sha256 "ed0be17d5a241be63ad8da3b9230ebbac185a7c0f4af8071350514f58a20cac3"
    end

    depends_on arch: :arm64
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.15.0/putilator-0.15.0-linux-arm64.tar.gz"
      sha256 "d356f4905956ddfa515e770e8f54193b65afd40a05afaf078041b7a9848c7e48"
    end
    on_intel do
      url "https://github.com/putdotio/putio-emulator/releases/download/v0.15.0/putilator-0.15.0-linux-x64.tar.gz"
      sha256 "01bbafd57b1ceb3b5a56ce43497331d65f50c7fbc127dbcde0286fa3a99ed615"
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
