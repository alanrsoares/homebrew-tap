class BeltFanout < Formula
  desc "Concurrent task and quality-gate runner with DAG and git diff filter"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-arm64.tar.gz"
      sha256 "84abd5c058f4e9e9cb9a42a927383e75d569358d3a27da18569bebe31ccf960a"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-x64.tar.gz"
      sha256 "a97d0fc90e8a934c92ba13de622d67b98a7c5119e316cb8ad65c618d2e81276d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-arm64.tar.gz"
      sha256 "ceafc8b73ef79bca79c63e90da3bbf17dafec1a9484338713ee1995b4b02997b"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-x64.tar.gz"
      sha256 "8e10fa8399739c9e70e01c9e87ea3e2bcebedf33ecc8b108099a48a998cab32c"
    end
  end

  def install
    bin.install "belt-fanout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-fanout --version")
  end
end
