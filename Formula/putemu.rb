class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.2.1/putemu-0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "30cf2ce06e74043ea8693fa2d9e8a3818b32d708b893b21ef0f4e9230978df51"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.2.1/putemu-0.2.1-linux-arm64.tar.gz"
      sha256 "707daa68f13f06cbba5b2466f30554f5cb30359dd9d05034f5071bd7c5875809"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.2.1/putemu-0.2.1-linux-x64.tar.gz"
      sha256 "1bd6fb7cd7c4dd2af67dae75b5478af39044c6adb689b7e80635002ca8aa1be3"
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
