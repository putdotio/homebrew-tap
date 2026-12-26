class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.5.0/putemu-0.5.0-macos-arm64.tar.gz"
  version "0.5.0"
  sha256 "8daf68295506034cae27ef0b07c956ee6641271afabd23d4058d9f5807a362f1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.5.0/putemu-0.5.0-linux-arm64.tar.gz"
      sha256 "e7a0bbab76ee66106b8cad5ed0db0c58b975cdd9e2b15101735e387a4f87b08b"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.5.0/putemu-0.5.0-linux-x64.tar.gz"
      sha256 "4b91e59488e782de97a91b0d1b9136b93c5d2922ec4b91fa1e747e051c489f27"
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
