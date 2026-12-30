class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.11.1/putemu-0.11.1-macos-arm64.tar.gz"
  version "0.11.1"
  sha256 "a10045af4b4a84bab0a8f4e9a7420139872e8f70d0bf692492d0162c8afe7cbe"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.11.1/putemu-0.11.1-linux-arm64.tar.gz"
      sha256 "2641921461c58b87aca7216d1db20b2fad7ed44b1199f6940ac95a9106d5572c"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.11.1/putemu-0.11.1-linux-x64.tar.gz"
      sha256 "8e790f6f4415fb615c3d2dcfc81298395af01c66dc4f292f6575054efca134cf"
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
