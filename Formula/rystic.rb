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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.108/rystic_0.0.108_darwin_arm64.tar.gz"
      sha256 "d9704aa24bf3770376e7ce8cf40e1b5c10f2c7790a9c49cf30d04163d1fada24"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.108/rystic_0.0.108_darwin_amd64.tar.gz"
      sha256 "287b34cefe9b24db159b6be6fe019869c43ef6695a03120a6dc46e60bfed29a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.108/rystic_0.0.108_linux_arm64.tar.gz"
      sha256 "448451e8c75102c5f4732ebaca58c1931a028192521464260db062f8196fc84a"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.108/rystic_0.0.108_linux_amd64.tar.gz"
      sha256 "108be0786a0a83e417fc4fd039306bb93a91ba3728efdefa9e176f44c9fd397c"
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
