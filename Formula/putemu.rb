class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.7.0/putemu-0.7.0-macos-arm64.tar.gz"
  version "0.7.0"
  sha256 "bd0b17e91748e556aa0b12a694b14ab808229a2abf0b330fe6ab7fa6fe8b0ce2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.7.0/putemu-0.7.0-linux-arm64.tar.gz"
      sha256 "3af5e29fe53122244e2c0011dccc224a918f075b5aced01ebea1349709a9da0d"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.7.0/putemu-0.7.0-linux-x64.tar.gz"
      sha256 "8ac610de672e95f65bd0739a8ee2d8ce3b0c47362d3021d4f24ceb69dc80e678"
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
