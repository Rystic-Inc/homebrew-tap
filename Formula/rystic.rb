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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.143/rystic_0.0.143_darwin_arm64.tar.gz"
      sha256 "c90e3f7292a9a000352cf976b29145fe9755469e56a6d9308a19f3c00a0edb22"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.143/rystic_0.0.143_darwin_amd64.tar.gz"
      sha256 "b6329c98f3780c389739beb802744ff275d2e9c89e231cfd3ea64cf895cccaa7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.143/rystic_0.0.143_linux_arm64.tar.gz"
      sha256 "5dc10d8f4bde39208a83e7ccb5d7d83eb3c69afac156fe6576103c6767728a9b"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.143/rystic_0.0.143_linux_amd64.tar.gz"
      sha256 "d88891f0b67d8237d7a707914eb1353e4a63b60282516fedbbed55de11621f62"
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
