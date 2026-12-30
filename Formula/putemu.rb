class Putemu < Formula
  desc "Offline put.io API emulator for building and testing clients"
  homepage "https://github.com/putdotio/homebrew-tap"
  url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.12.0/putemu-0.12.0-macos-arm64.tar.gz"
  version "0.12.0"
  sha256 "0f465d4bb924f1971beb750e037be34476a7fd9596ffd0fc3c8dbdf605a212d5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.12.0/putemu-0.12.0-linux-arm64.tar.gz"
      sha256 "ea69ccadc45b7117960e9d6b3a9f82dbe91e6fa820327c529f4d797cc52f6f99"
    end
    on_intel do
      url "https://github.com/putdotio/homebrew-tap/releases/download/putemu-v0.12.0/putemu-0.12.0-linux-x64.tar.gz"
      sha256 "b3b5532562baf896d56f6637be91305ca7ac199d2193517974bfc27393d819ec"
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
