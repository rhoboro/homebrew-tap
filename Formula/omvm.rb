class Omvm < Formula
  desc "Small VM manager for local development"
  homepage "https://github.com/rhoboro/omvm"
  url "https://github.com/rhoboro/omvm/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "c47a371ece83100d3b41b3b109518254323b21353b34c157f6fdabe974bd6f53"
  license "MIT"

  bottle do
    root_url "https://github.com/rhoboro/homebrew-tap/releases/download/omvm-0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "8cead58396d8dc0c4a711f1d90d24cf28696b1df6731b5cfd55b0d3298803269"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "40cf79acd7cde995a08ee2ddf41ab6f833723923d4374426c00e728b19ed02ea"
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
