# typed: true
# frozen_string_literal: true

class PutioCli < Formula
  desc "Agent-first cli for the put.io api"
  homepage "https://github.com/putdotio/putio-cli"
  url "https://github.com/putdotio/putio-cli/archive/refs/tags/v2.1.6.tar.gz"
  sha256 "f3d722ca2e9af6bb74dadfb5a2f509f6a9b3f1a8a32b9e68e58c0523a170a73b"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.6/putio-cli-2.1.6-darwin-arm64.tar.gz"
      sha256 "26e9c9de93014a2aa141ed2b6c344f27a7a0ff2313ce5e9ced430a219d121421"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.6/putio-cli-2.1.6-linux-amd64.tar.gz"
      sha256 "ede8ef5d2de32cc7228586ce3698fbbd6b882e06f590f679066bbfb3f14ecda8"
    end
  end

  def install
    bin.install "putio"
  end

  test do
    output = shell_output("#{bin}/putio version")
    assert_match "putio", output
    assert_match version.to_s, output
  end
end
