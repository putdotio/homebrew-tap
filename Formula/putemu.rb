class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.4/putemu-0.1.4-macos-arm64.tar.gz"
  version "0.1.4"
  sha256 "6c94ea4a426d6bd03418436ae3f44e37ea217d781b1d34af7e4dbee5e40dfceb"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.4/putemu-0.1.4-linux-arm64.tar.gz"
      sha256 "7061686ff7d1038351229d7dc82736047bed7d210bca0e7e2c644ffb419f8093"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.4/putemu-0.1.4-linux-x64.tar.gz"
      sha256 "06b106a69cf19fc053c32d77154ba633a0b256eaa4983fad4ff83840d5cafd5e"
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
