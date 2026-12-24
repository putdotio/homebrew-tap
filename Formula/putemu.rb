class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.2/putemu-0.1.2-macos-arm64.tar.gz"
  version "0.1.2"
  sha256 "b9d12dc17f323abe9353cb6f52e53ab810ec6cb4c7748930d0b409a2f5686c27"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.2/putemu-0.1.2-linux-arm64.tar.gz"
      sha256 "21537dc2a487b3783da15613b2fafa1c944dab0041c9b5e550576118a758983d"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.1.2/putemu-0.1.2-linux-x64.tar.gz"
      sha256 "7864151f0ec8360bcd1e8c25425c345afafd764ad3e31121522ba2f48ba06e8f"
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
