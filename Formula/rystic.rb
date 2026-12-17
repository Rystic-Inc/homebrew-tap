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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.161/rystic_0.0.161_darwin_arm64.tar.gz"
      sha256 "5f13de79f4558f6f5cb2026e91e9ff5cad69d8271a440d612a14dba450d06baa"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.161/rystic_0.0.161_darwin_amd64.tar.gz"
      sha256 "e166b48e6da7fdcd5d06e18e34a46b09d33c5547be18c42ab876b33e0f0c2517"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.161/rystic_0.0.161_linux_arm64.tar.gz"
      sha256 "b0378bd7069cbeb6232668507269bc1c2774947836d65b5426a737e474a3165a"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.161/rystic_0.0.161_linux_amd64.tar.gz"
      sha256 "52bbbd914da5754644b1470b044b0ffc65dcde4d1cdbafbec7c3c24e396f794d"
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
