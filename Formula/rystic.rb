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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.136/rystic_0.0.136_darwin_arm64.tar.gz"
      sha256 "c7a133d312a578667433cf834c643ea3a077b7c6a1ad68fd73d73ccc0b878185"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.136/rystic_0.0.136_darwin_amd64.tar.gz"
      sha256 "519f900e7b1c8de8f95cb5ef60b983bb194f6ad7e51602efe4491120314f1fd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.136/rystic_0.0.136_linux_arm64.tar.gz"
      sha256 "1684a144cfe9fa9297c42e125f8dbed470539ebe2cb484c05c528ebb3f769b90"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.136/rystic_0.0.136_linux_amd64.tar.gz"
      sha256 "b2db43c46d5925600ac20dd8a91260150ba56a3cdec80d3e2b20a92da0ec264b"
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
