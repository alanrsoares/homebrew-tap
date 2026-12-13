class BeltJwt < Formula
  desc "JWT decoder, claim extractor, and timestamp humanizer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-arm64.tar.gz"
      sha256 "5728d5df67acebc440784521900baba4118e5dfb41e5b17da49a1971ae5a98c5"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-x64.tar.gz"
      sha256 "f922d93d2f02d8a190ca736ff5a2297a716f43eff55c4dbd672b3d1d7d6af1f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-arm64.tar.gz"
      sha256 "7819bcccb6fca0844ecd5ef8c057f5f20e692cb863dd40211f16dced252fa952"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-x64.tar.gz"
      sha256 "593993fe2c4005ddef56ccecb405a8f870c30548820c04b9286263238d5fcee1"
    end
  end

  def install
    bin.install "belt-jwt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-jwt --version")
  end
end
