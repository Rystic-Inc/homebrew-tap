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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.118/rystic_0.0.118_darwin_arm64.tar.gz"
      sha256 "92b0637d1556efe84f5189a36ff4b41973704a7857a9b37f7bd48857b7a7b9ae"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.118/rystic_0.0.118_darwin_amd64.tar.gz"
      sha256 "f8c8124abbd40bc8f61fdde2fa564eb33acfe4be1cc86f26849051da2db1924c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.118/rystic_0.0.118_linux_arm64.tar.gz"
      sha256 "b9ab8ee323fb9c997320d2f4add46210fbbbc4dd9cfe66c99fe243c5ced45eb9"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.118/rystic_0.0.118_linux_amd64.tar.gz"
      sha256 "9a341511543c7aa63daf1f06200953be4f3e10418b9b23261a5d1c59d1098846"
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
