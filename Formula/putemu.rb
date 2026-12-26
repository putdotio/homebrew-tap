class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.3.0/putemu-0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "18891c44f502a15d2c08274585f7feb0a9d821b73601b36726621d45c4feb10f"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.3.0/putemu-0.3.0-linux-arm64.tar.gz"
      sha256 "742ab5875ea9c8dbca11c782472ac7704fc9ab5143844fcd8c10a1409b51150e"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.3.0/putemu-0.3.0-linux-x64.tar.gz"
      sha256 "c57882042f53727d17a5a0668397abccffe13fdf454d9038f20387ccba69e1e4"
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
