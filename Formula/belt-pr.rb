class BeltPr < Formula
  desc "Terminal GitHub pull request overview and media uploader"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-arm64.tar.gz"
      sha256 "4b946198fd65ec4199c03d3d1a60d9aa33e27c3da97fa24057a2234c773d60ab"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-x64.tar.gz"
      sha256 "c750b08db8366e1b49f83d21a63bab1c0b2e3aa4b8436b54d0efa1cb3ab7d392"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-arm64.tar.gz"
      sha256 "1c98d2ff59b62be8072e17911fca48c54722033b61d5774a2e2f216debf9b4e9"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-x64.tar.gz"
      sha256 "119be4b1db092cf88b6150b05985a97f32cb239b2b5c05178502c246cef97d96"
    end
  end

  def install
    bin.install "belt-pr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-pr --version")
  end
end
