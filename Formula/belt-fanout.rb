class BeltFanout < Formula
  desc "Concurrent task and quality-gate runner with DAG and git diff filter"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-arm64.tar.gz"
      sha256 "d5a355c1ee880140f3bc7d13b6205ee4a40df1d9cf1a2093f4fa573312241e9a"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-x64.tar.gz"
      sha256 "1327b1cc8b45dd429fbf74397549a30e1d893b194bac2e396192a0afe832df9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-arm64.tar.gz"
      sha256 "25f737ffebc8e860f0cc10211fde4e1c9eea05f4c75e978b3de5ee60ccaa71d8"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-x64.tar.gz"
      sha256 "6db2f28c3e12a1b8d12a9c12abdfed44f37cd9f2cccedba8ca99373720fc2547"
    end
  end

  def install
    bin.install "belt-fanout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-fanout --version")
  end
end
