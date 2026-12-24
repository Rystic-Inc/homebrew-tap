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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.173/rystic_0.0.173_darwin_arm64.tar.gz"
      sha256 "c3baf09e8b63d18f45540d0387e805d936d666e2933549ea9144c89e8c1ad54a"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.173/rystic_0.0.173_darwin_amd64.tar.gz"
      sha256 "84c2e2a6808af47ecd973171debf0aea4cfbc996e42a099dfef814409ce6d582"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.173/rystic_0.0.173_linux_arm64.tar.gz"
      sha256 "e760188d5c123285bed458fa380cebda8491f1f41226b18759d804e142bba344"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.173/rystic_0.0.173_linux_amd64.tar.gz"
      sha256 "70bac237f4951a43289e1de8fd235756cf4c27da4c30fab67741ed9c17b6b6d1"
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
