class Forkweb < Formula
  desc "Mount Merkle-verified compute state from any URL over zero-sudo NFSv3"
  homepage "https://github.com/rossbuckley/forkweb"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rossbuckley/forkweb/releases/download/v#{version}/forkweb-darwin-arm64.tar.gz"
      sha256 "345720a2eb5ef087f7ce838ff06e9c3c76c0352a33eebea422184022b48fd59a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rossbuckley/forkweb/releases/download/v#{version}/forkweb-linux-x86_64.tar.gz"
      sha256 "8b19f65e66a5c51f8e4205fc966decac47229a47665f8b687d5c0aa677b24789"
    end
    on_arm do
      url "https://github.com/rossbuckley/forkweb/releases/download/v#{version}/forkweb-linux-arm64.tar.gz"
      sha256 "90f870b6d8a79c616bacadc08abd7de3dbb55907fc14405bfbedd8054e6c7471"
    end
  end

  def install
    bin.install "forkweb"
  end

  test do
    assert_match "URL-addressable live compute state", shell_output("#{bin}/forkweb --help")
  end
end
