class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.11.0/putemu-0.11.0-macos-arm64.tar.gz"
  version "0.11.0"
  sha256 "7f2c4201c0864ce140b251a4a169d24c5a32c6bd9016e3f0c93f64e7686915d4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.11.0/putemu-0.11.0-linux-arm64.tar.gz"
      sha256 "edbc323f7b0b9e92c3d8a37c9efef4e08e01d4d51a38a0e11a75183758b22545"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.11.0/putemu-0.11.0-linux-x64.tar.gz"
      sha256 "c74f3288f8f988a843a8fc70d95753592217d636c68f3ccb7e070141dd8aa758"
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
