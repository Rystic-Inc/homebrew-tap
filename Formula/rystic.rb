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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.103/rystic_0.0.103_darwin_arm64.tar.gz"
      sha256 "4c342ea3938c4d5a14396ee959e4885300f5f7d4063917bab62e03bc6a89f7d4"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.103/rystic_0.0.103_darwin_amd64.tar.gz"
      sha256 "34ce43786e26fe31722424610617a1e7c72ccc7e78442bbb2c965a1ae60f8164"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.103/rystic_0.0.103_linux_arm64.tar.gz"
      sha256 "a9a3bff66cbc9a47d80432d0191861135f0fc858da12e87fff78115b4cb8daba"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.103/rystic_0.0.103_linux_amd64.tar.gz"
      sha256 "abf3282c1bb366a4c74175462ec8ca86728aa689287a748ec3040288c711be30"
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
