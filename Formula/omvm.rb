class Omvm < Formula
  desc "Small VM manager for local development"
  homepage "https://github.com/rhoboro/omvm"
  url "https://github.com/rhoboro/omvm/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "3d518748539292874ef28a1524f26d3781864de6ceae2767da37d1655db87c27"
  license "MIT"

  bottle do
    root_url "https://github.com/rhoboro/homebrew-tap/releases/download/omvm-0.8.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "ec5dad5ad4240913095a9d5849d6cb834266fffcc1e00b1d4b0fd481e48a30c8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "64fb7d14c8fce3236b5c666ec3c8d06b1e20da4e63bc43a636d4b36e1d05828b"
  end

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
