class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.10.1/putemu-0.10.1-macos-arm64.tar.gz"
  version "0.10.1"
  sha256 "6e0f359b2bb28ff0521b28385bd66da762fd6e88606814f0d677cae6cbec4bb4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.10.1/putemu-0.10.1-linux-arm64.tar.gz"
      sha256 "6492cfd8e2a755fb01405aa87dfb2efa2c1209e5a68f2555dcd782f550110035"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.10.1/putemu-0.10.1-linux-x64.tar.gz"
      sha256 "61dae773154b97421bff27f75f6b98d884ef3488578ca27a54d9bbab064c2440"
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
