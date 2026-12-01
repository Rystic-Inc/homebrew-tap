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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.119/rystic_0.0.119_darwin_arm64.tar.gz"
      sha256 "0e892c02f6b680f6e3192f24dbc658c9891a82c60cfad46ea5680c3efc3630ca"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.119/rystic_0.0.119_darwin_amd64.tar.gz"
      sha256 "1cd847cabbdf35d584671262502f7c740338bc882560300b777c8b56b4dfae96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.119/rystic_0.0.119_linux_arm64.tar.gz"
      sha256 "b94fdfa1452081de63376befb62ae8c591386e610c79415a26fdaf794b5cf36b"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.119/rystic_0.0.119_linux_amd64.tar.gz"
      sha256 "f34b905146467c4ca8aa349bd70577dab876e867c1a178bca27bda32272fec08"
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
