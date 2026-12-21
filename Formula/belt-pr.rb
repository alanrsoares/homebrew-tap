class BeltPr < Formula
  desc "Terminal GitHub pull request overview and media uploader"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-arm64.tar.gz"
      sha256 "f69948adca55954135601141e1a4d996f4bb54395812427c404b08a504da4c92"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-x64.tar.gz"
      sha256 "d71b82b6dc954453de0a8d3c055f888ca1a2411ed4ec8c40efc069eb608108f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-arm64.tar.gz"
      sha256 "f6028694afbe9e3cb977f4fa5de28fc221a5179b77b8264631db0a39d51db9eb"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-x64.tar.gz"
      sha256 "8c14232893260efb51b2ad8c0f3d89576cda0f5a995a15f68821448c1c04f6a1"
    end
  end

  def install
    bin.install "belt-pr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-pr --version")
  end
end
