class Omvm < Formula
  desc "Small VM manager for local development"
  homepage "https://github.com/rhoboro/omvm"
  url "https://github.com/rhoboro/omvm/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "b18bbaf0dfe16c88ee26632e320ac18d00ec33d650df1794e345bd87bd4fe12b"
  license "MIT"

  bottle do
    root_url "https://github.com/rhoboro/homebrew-tap/releases/download/omvm-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "5e119a8fc16d3d3f8d08c33decdf1e63c9178f1245575a037aa244ec38c670dd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ceb707cf0fdead75ec26663f0fec7e31e198095bed2e2f31d16ce30f9cdec6f6"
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
