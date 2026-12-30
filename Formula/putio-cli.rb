# typed: true
# frozen_string_literal: true

class PutioCli < Formula
  desc "Agent-first cli for the put.io api"
  homepage "https://github.com/putdotio/putio-cli"
  url "https://github.com/putdotio/putio-cli/archive/refs/tags/v2.1.7.tar.gz"
  sha256 "6f11ab5d4075f27320ad9992e561aa20ca73bf555b3445cf6cb34788c6b9c9a9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.7/putio-cli-2.1.7-darwin-arm64.tar.gz"
      sha256 "49d80c307f95f7889930553bdf9dea78c7cfaf92a4c2561d4219d23973e4c346"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.7/putio-cli-2.1.7-linux-amd64.tar.gz"
      sha256 "d6807cdbe23444ecda7562d0689626015a9dbd01d1042c4d2e8b5851e69768df"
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
