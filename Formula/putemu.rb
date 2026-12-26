class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.2.0/putemu-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "3ab4c95b6da7634cd3b328a1d8525aae5e334ec4502c9e6721b5d1bfb74b4cda"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.2.0/putemu-0.2.0-linux-arm64.tar.gz"
      sha256 "ec71c6828254689d890de99f797d783e940358bf46e3ae7c1e286f78449b8154"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.2.0/putemu-0.2.0-linux-x64.tar.gz"
      sha256 "1a66aa53fa52f603772be236532029f084a6d6abf13b04893cd0e853cdf4a1c1"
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
