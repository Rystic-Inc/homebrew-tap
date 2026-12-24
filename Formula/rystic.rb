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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.170/rystic_0.0.170_darwin_arm64.tar.gz"
      sha256 "9b4c25b32447f791eddd0762f601f9da77d5ba00f3e36c9606650e848ce9eb5b"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.170/rystic_0.0.170_darwin_amd64.tar.gz"
      sha256 "4d8949f4eaa12c0ad3c0cd52d79a68f2a3a567dd05ff846573378ff2a2a02996"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.170/rystic_0.0.170_linux_arm64.tar.gz"
      sha256 "000170c01af2a649fccc09cec6d089745ea6451b28cb5ee7b43779a6e3d3e871"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.170/rystic_0.0.170_linux_amd64.tar.gz"
      sha256 "a07f72d2e132df2135440965beb46db5b8b68ce8bf3c21a0de6b3936548c52ea"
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
