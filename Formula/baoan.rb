# typed: false
# frozen_string_literal: true

class Baoan < Formula
  desc "Self-hosted open-source secret manager, syncs, Agent Vault & Radar CLI"
  homepage "https://baoan.io"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/dev-creations/baoan.io/releases/download/v#{version}/baoan_#{version}_darwin_amd64.tar.gz"
      sha256 "46e25d3dda6f951ac1ec3ecd2579cedf69bea10d818c607cebdad33549c3e2b8"
    end
    on_arm do
      url "https://github.com/dev-creations/baoan.io/releases/download/v#{version}/baoan_#{version}_darwin_arm64.tar.gz"
      sha256 "278255a7633a9abf37c144355bd55513ddb64c03088e162aca5f3125e8106158"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dev-creations/baoan.io/releases/download/v#{version}/baoan_#{version}_linux_amd64.tar.gz"
      sha256 "e2a0ec186e2755fe093d623b479577534f2f0dacd4898f761406e56c2cda7cb4"
    end
    on_arm do
      url "https://github.com/dev-creations/baoan.io/releases/download/v#{version}/baoan_#{version}_linux_arm64.tar.gz"
      sha256 "b941fe4192357c62a6e76748a9cec2c349bd7f41e01f3a12327c8d38a7fe64ca"
    end
  end

  def install
    bin.install "baoan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baoan --version")
  end
end
