class BeltPortkill < Formula
  desc "Sub-millisecond port inspector and process killer"
  homepage "https://github.com/alanrsoares/belt"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-arm64.tar.gz"
      sha256 "b3847b173eb94be4f401ca6bd724e2a46b4bda88a41dee742701f5680176e379"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-x64.tar.gz"
      sha256 "7f563f7627ad20dcd19c24727a46d04ef7dfe5eebc879525103a1dbe6da12c14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-arm64.tar.gz"
      sha256 "d20b6be01f70e0239672273880fd1f5664751b31137e8e22e2b915b748b5bf4a"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-x64.tar.gz"
      sha256 "297522fab2abf77e7ea3eb2a1eb44c03911f189214d5b8a5019303f90210f926"
    end
  end

  def install
    bin.install "belt-portkill"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-portkill --version")
  end
end
