class BeltPr < Formula
  desc "Terminal GitHub pull request overview and media uploader"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-arm64.tar.gz"
      sha256 "187b6a6bf4dce3d35b3b49341e8086abab1540debcc453ecb33eed344af1b0ff"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-x64.tar.gz"
      sha256 "9f6b23cb64f3f8e132afbc9c974ac275fd2d3a0a987ed2718393bd067c961fa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-arm64.tar.gz"
      sha256 "b1b39ea82fd78bd730a0ba4d9ad44480159c9acbfa7acc354afc00863553f65a"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-x64.tar.gz"
      sha256 "35882fa7b017634df39c71c980bcb8cbe957f7fa2edbc1d2f913e555da492046"
    end
  end

  def install
    bin.install "belt-pr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-pr --version")
  end
end
