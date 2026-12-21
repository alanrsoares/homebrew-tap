class BeltFanout < Formula
  desc "Concurrent task and quality-gate runner with DAG and git diff filter"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-arm64.tar.gz"
      sha256 "e653669e8cb86b60adfd37aea47cbe9e85b0deb4fff77913042c9070d99aa0f4"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-x64.tar.gz"
      sha256 "7fcc675aa528a00f5c3c3f6690451851552895532a63361d087ecac09d7a07db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-arm64.tar.gz"
      sha256 "bde944679022c796baf6a7900c8a265db851ad5c8b679d7c4f6d624d79b42017"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-x64.tar.gz"
      sha256 "7bedee33a82e925ef8b4c5952214dea58b2e4eaf73f495a93e3cd64a7ae2d190"
    end
  end

  def install
    bin.install "belt-fanout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-fanout --version")
  end
end
