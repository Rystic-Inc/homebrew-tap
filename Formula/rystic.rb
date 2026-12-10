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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.149/rystic_0.0.149_darwin_arm64.tar.gz"
      sha256 "4a586a12edbd56b69f90a6ef3c7692ebe7ee6f057122a77f05cbc9c287430733"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.149/rystic_0.0.149_darwin_amd64.tar.gz"
      sha256 "8c2ec3702312f399dc14d299d319476513f10023d5af11c2fdd4860a1979ebd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.149/rystic_0.0.149_linux_arm64.tar.gz"
      sha256 "50b638050dd927ba26710a4c5cd54fe4a3372c71d6dc6335c2a8bb2a07518c55"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.149/rystic_0.0.149_linux_amd64.tar.gz"
      sha256 "5e536bb802742b399380b07a5bcf388e085871cbb526f8298027cd10e2e05c1e"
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
