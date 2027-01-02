# typed: true
# frozen_string_literal: true

class PutioCli < Formula
  desc "Agent-first cli for the put.io api"
  homepage "https://github.com/putdotio/putio-cli"
  url "https://github.com/putdotio/putio-cli/archive/refs/tags/v2.1.9.tar.gz"
  sha256 "3e25eff5462495052d1045cf3944c97809bd685d422e959b42b8262fc33bd786"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.9/putio-cli-2.1.9-darwin-arm64.tar.gz"
      sha256 "4978e2ac1f37323ed3d41bdfda941399228b515a88e42f82f5103747300d8502"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/putdotio/putio-cli/releases/download/v2.1.9/putio-cli-2.1.9-linux-amd64.tar.gz"
      sha256 "069a3bdd7948213607e7304b7277720b22a5a315edb9d2e2d3dce3cf773439d5"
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
