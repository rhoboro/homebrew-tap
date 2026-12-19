class Omvm < Formula
  desc "Small VM manager for local development"
  homepage "https://github.com/rhoboro/omvm"
  url "https://github.com/rhoboro/omvm/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "d91877c609e27d38b7d8cda3c30b8eaa1d119d442a1d793ecb00432e47847878"
  license "MIT"

  bottle do
    root_url "https://github.com/rhoboro/homebrew-tap/releases/download/omvm-0.5.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "56ec998093ae5d5720a5907487bfd317f83be5c0d7a20a9f3cc106b8f55337a8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6d57dc2d06c5c286599f1bba818117f19fb88a4acc18b8b1acb50a145ac83e28"
  end

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on "e2fsprogs"
  depends_on "libkrun@1"
  depends_on "libkrunfw@5"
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
