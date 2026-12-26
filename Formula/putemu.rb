class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.6.0/putemu-0.6.0-macos-arm64.tar.gz"
  version "0.6.0"
  sha256 "09fc55345a343e83fe22038790debab109e33ee79f74a97451d675a920127ede"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.6.0/putemu-0.6.0-linux-arm64.tar.gz"
      sha256 "570341f0f14fd78d2d4b3d9b05b2f24dc88869f2636a13aaaf18c8b0529d8c9f"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.6.0/putemu-0.6.0-linux-x64.tar.gz"
      sha256 "293f8f067a9448cb4d2a3b7c55b85252d3e0893a0e430aaf927f4aeeb1d8e5ea"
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
