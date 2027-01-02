# typed: true
# frozen_string_literal: true

class PutioCli < Formula
  desc "Agent-first cli for the put.io api"
  homepage "https://github.com/putdotio/putio-cli"
  url "https://github.com/putdotio/putio-cli/archive/refs/tags/v2.1.8.tar.gz"
  sha256 "fd5f0a05016f943399b5847ce62aee4a80a1cff2dd260a695b00281ee67ddaf4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.8/putio-cli-2.1.8-darwin-arm64.tar.gz"
      sha256 "f24f82ccb834ab8d0278b4efd37f488453bca54bf85bec77077961e7dbe6a45e"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.8/putio-cli-2.1.8-linux-amd64.tar.gz"
      sha256 "9c42428c11364992b37ec41aded59d2a86eb4719ca4863b7e301874cbb424b1b"
    end

    depends_on arch: :x86_64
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
