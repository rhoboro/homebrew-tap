class Omvm < Formula
  desc "Small VM manager for local development"
  homepage "https://github.com/rhoboro/omvm"
  url "https://github.com/rhoboro/omvm/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "eb77378b85990d42a6a7fdf90cd97e908ce9d5b7d47583f286916b0ece50d946"
  license "MIT"

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on "e2fsprogs"
  depends_on "libkrun"
  depends_on "libkrunfw"
  depends_on "libslirp"
  depends_on :macos

  def install
    # .cargo/config.toml links through scripts/link-sign.sh, which adds the Hypervisor entitlement.
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omvm --version")
    assert_match "com.apple.security.hypervisor",
                 shell_output("codesign -d --entitlements - --xml #{bin}/omvm 2>&1")
  end
end
