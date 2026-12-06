class Omvm < Formula
  desc "Small VM manager for local development"
  homepage "https://github.com/rhoboro/omvm"
  url "https://github.com/rhoboro/omvm/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "92781b16150f1b42019fa88332aec98671802778fa6fd86ee526601fbecf1e67"
  license "MIT"

  bottle do
    root_url "https://github.com/rhoboro/homebrew-tap/releases/download/omvm-0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "0a24f4f6b7174b593ed5fd8b049b4ea11ce7b1e6356dd839b139c6fda12349e2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "083d9cbcf5f29ab3ec79c0d408dc153833e34351470ec0ce98078621e7eebfdd"
  end

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on "e2fsprogs"
  depends_on "libkrun"
  depends_on "libkrunfw"
  depends_on :macos

  resource "gvproxy" do
    url "https://github.com/containers/gvisor-tap-vsock/releases/download/v0.9.1/gvproxy-darwin"
    sha256 "25d14c07b1aa04a99ceca014be7fb723be045a8884320b59e5b14dbe58e1eff3"
  end

  def install
    resource("gvproxy").stage { libexec.install "gvproxy-darwin" => "gvproxy" }
    # The release asset is downloaded without the execute bit.
    chmod 0755, libexec/"gvproxy"
    # .cargo/config.toml links through scripts/link-sign.sh, which adds the Hypervisor entitlement.
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_predicate libexec/"gvproxy", :executable?
    assert_match version.to_s, shell_output("#{bin}/omvm --version")
    assert_match "com.apple.security.hypervisor",
                 shell_output("codesign -d --entitlements - --xml #{bin}/omvm 2>&1")
  end
end
