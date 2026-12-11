class Rystic < Formula
  desc "Run stateful simulators of real APIs for agent testing"
  homepage "https://www.rystic.ai/"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.152/rystic_0.0.152_darwin_arm64.tar.gz"
      sha256 "fac214b7ffcebd5717b6d00bbbe27ca291d553a76d28881d5d64854048a46897"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.152/rystic_0.0.152_darwin_amd64.tar.gz"
      sha256 "d054af67a0cac8a88fc0b70a4547dd5670a6ec68b78890055a993cc68d971063"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.152/rystic_0.0.152_linux_arm64.tar.gz"
      sha256 "3158bf5609230bc0d95c6375980db760d0c02b5269a710f0f5c95a6c550fc377"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.152/rystic_0.0.152_linux_amd64.tar.gz"
      sha256 "67cf78f3d52b96ae7c52ae46ded4492a9897acbb5baa542fa4d47695a424e479"
    end
  end

  def install
    bin.install "rystic"
  end

  def caveats
    <<~EOS
      Upgrade with `brew upgrade rystic`, not `rystic self-update`.

      If macOS says Apple could not verify rystic, clear the download
      quarantine after each install or upgrade, before running rystic:
        chmod u+w #{opt_bin}/rystic
        xattr -d com.apple.quarantine #{opt_bin}/rystic
      If macOS already moved rystic to the Trash, run `brew reinstall rystic`
      first.
    EOS
  end

  test do
    assert_match "rystic #{version}", shell_output("#{bin}/rystic --version")
  end
end
