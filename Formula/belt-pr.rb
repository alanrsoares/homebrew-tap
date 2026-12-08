class BeltPr < Formula
  desc "Terminal GitHub pull request overview and media uploader"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-arm64.tar.gz"
      sha256 "6bfd81ff66ae2b392b48d074a79adf8abd343da719f4b29cadc897340f0b150f"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-x64.tar.gz"
      sha256 "6f7a7358388a67d77e9f14dddc013b784b162dd9135bce9e056413314a49af26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-arm64.tar.gz"
      sha256 "14570e8cdc4732a601afee39b964b84a961d41fb9e5ac2ff7eabbad140edacc5"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-x64.tar.gz"
      sha256 "ccb93db2688bdb374d2bd9d16316c244a6301d303ee16065d2d1185929b44594"
    end
  end

  def install
    bin.install "belt-pr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-pr --version")
  end
end
