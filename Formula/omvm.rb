class Omvm < Formula
  desc "Small VM manager for local development"
  homepage "https://github.com/rhoboro/omvm"
  url "https://github.com/rhoboro/omvm/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "efd7b862d357ec4e07235782dfc8a22ff58625f7f47bb465e920693bcf7adf7d"
  license "MIT"

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on "e2fsprogs"
  depends_on "libkrun"
  depends_on "libkrunfw"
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
