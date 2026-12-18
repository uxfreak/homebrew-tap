class Sky < Formula
  desc "Run tasks in your real Mac apps through ChatGPT Skydive, safely from many sessions"
  homepage "https://github.com/uxfreak/sky"
  url "https://github.com/uxfreak/sky/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "23f42af98e6764dd5db7642587213d1ad3b6d6a7f68d00f50e8b7a1e84cb4e17"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "sky"
    bin.install ".build/release/sky"
  end

  def caveats
    <<~EOS
      Once per Mac, let the app that runs sky (your terminal or agent) use Accessibility:
        sky setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky --version")
  end
end
