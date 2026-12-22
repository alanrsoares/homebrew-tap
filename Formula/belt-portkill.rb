class BeltPortkill < Formula
  desc "Sub-millisecond port inspector and process killer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-arm64.tar.gz"
      sha256 "834ca1c4b5836a7127af099d2fc87f3c649778bc4fe583bc893161e6d3c5efbe"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-x64.tar.gz"
      sha256 "6db6aebdcfa157bfb8801fc30eb400f1d43d68c14449a2bca6ff1d6e853e4031"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-arm64.tar.gz"
      sha256 "a83b1121850ae03b99154a8c6538c6e2ba9be4a0059556d11e245020c43cb458"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-x64.tar.gz"
      sha256 "fe7777bea96193270e08546cba6714e78a533a71be6d8093b8e7282597115a42"
    end
  end

  def install
    bin.install "belt-portkill"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-portkill --version")
  end
end
