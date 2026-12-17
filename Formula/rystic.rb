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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.156/rystic_0.0.156_darwin_arm64.tar.gz"
      sha256 "64bcb26b18b1e661f4dd30cfc22f54d555ef011506e046bc9994ae89425de8e3"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.156/rystic_0.0.156_darwin_amd64.tar.gz"
      sha256 "470b55cbe1ffa4f03795dc41e736cac02cd48fa4710a2a0c9b27c5b987e9bc9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.156/rystic_0.0.156_linux_arm64.tar.gz"
      sha256 "814584e51c745f6e47653131774243ad4a98a356dd65dc7660e831bba10b11d1"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.156/rystic_0.0.156_linux_amd64.tar.gz"
      sha256 "a8589ebbddc24e5f1cdf66cbcf6d41494a4314274814a1e34324cc621d4d8590"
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
