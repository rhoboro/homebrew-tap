class LibkrunfwAT5 < Formula
  desc "Dynamic library bundling the guest payload consumed by libkrun"
  homepage "https://github.com/libkrun/libkrunfw"
  # The prebuilt archive carries the guest kernel as C source, so only the library is compiled.
  url "https://github.com/libkrun/libkrunfw/releases/download/v5.6.4/libkrunfw-prebuilt-aarch64.tgz"
  sha256 "db126ed9775e0f92fc910a90a8b7ff52bdf55644b5edc75977115f81603e48c9"
  license all_of: ["LGPL-2.1-only", "GPL-2.0-only"]

  keg_only :versioned_formula

  depends_on arch: :arm64
  depends_on :macos

  def install
    system "make"
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    (testpath/"test.c").write <<~C
      int krunfw_get_version();
      int main()
      {
         return krunfw_get_version() == 5 ? 0 : 1;
      }
    C
    system ENV.cc, "test.c", "-L#{lib}", "-lkrunfw", "-Wl,-rpath,#{lib}", "-o", "test"
    system "./test"
  end
end
