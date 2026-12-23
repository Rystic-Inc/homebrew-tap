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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.168/rystic_0.0.168_darwin_arm64.tar.gz"
      sha256 "2c919845852072bae8a5e01bbac5722d184838271d74057483e9c0422bf3c162"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.168/rystic_0.0.168_darwin_amd64.tar.gz"
      sha256 "f51f50534034ed2188583b5fc166e3cf6699897b6e8d4bd3ce0a069d4f0df898"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.168/rystic_0.0.168_linux_arm64.tar.gz"
      sha256 "f3542a2093cb296c5fd52fe5189c610a7864b40f651efed6318a81c5d9e3fecf"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.168/rystic_0.0.168_linux_amd64.tar.gz"
      sha256 "5bb4dc33355c1c1e1887a76784007bd38ac9c2e84c111fd34601442efc9b01ca"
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
