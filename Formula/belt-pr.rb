class BeltPr < Formula
  desc "Terminal GitHub pull request overview and media uploader"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-arm64.tar.gz"
      sha256 "a6932ddbd114355d499b780b4d37cb85d4bab4f2368dcf2cbef578dfdc8257aa"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-x64.tar.gz"
      sha256 "c7a1b93eae2e3c2ed63d323d9927a3508a3c5ba14ffa6428144b701cb3d85e9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-arm64.tar.gz"
      sha256 "89ab4cb8010297bc709a37865e59e11cf16e61825fb398499c2d93c11613b313"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-x64.tar.gz"
      sha256 "bacf9e365f0e8dd2fb6c34c1cd96e3e29fbfc20a18759d6ccc0821bb9b303214"
    end
  end

  def install
    bin.install "belt-pr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-pr --version")
  end
end
