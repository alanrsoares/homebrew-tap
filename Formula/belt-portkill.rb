class BeltPortkill < Formula
  desc "Sub-millisecond port inspector and process killer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-arm64.tar.gz"
      sha256 "3dc821fb17903b3782168dc9cf918799c59540edf7d9c4a980d01e0061f2fc1f"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-x64.tar.gz"
      sha256 "baba7fa429e459a8e7f3bbd1054596a5aaf77afd3c39722e26b97ac91de7a835"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-arm64.tar.gz"
      sha256 "a2461bc96b827a928e64d07e5a17f50031dbe012ebe8782553d2f4c01d061baf"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-x64.tar.gz"
      sha256 "c48b97bfc560f51a68c55d0c98310c17e7b7964a3e7c5abb47754162852da83c"
    end
  end

  def install
    bin.install "belt-portkill"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-portkill --version")
  end
end
