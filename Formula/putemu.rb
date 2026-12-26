class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.3.1/putemu-0.3.1-macos-arm64.tar.gz"
  version "0.3.1"
  sha256 "474c0c715e77fb29ee8563a254a352b049426a2e7633dbdeb56f596d2fc887e0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.3.1/putemu-0.3.1-linux-arm64.tar.gz"
      sha256 "f1a02cfdf5d17ad1709f16df1c5a2b2a8cba8f20be706e3cf3a5dfec9092ab44"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.3.1/putemu-0.3.1-linux-x64.tar.gz"
      sha256 "f3de6ce64fbe1016adcea4521a02dab995a458503fb545cf91396e7c4b7fbc93"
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
