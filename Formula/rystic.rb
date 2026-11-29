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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.105/rystic_0.0.105_darwin_arm64.tar.gz"
      sha256 "bb2659e21887bd229a8960a62d90065c210112e76ed192e39da3d050d34a340b"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.105/rystic_0.0.105_darwin_amd64.tar.gz"
      sha256 "18662c00368b97f363b7b8d8a1d2413628d3df9c432781800661d6fd04f39585"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.105/rystic_0.0.105_linux_arm64.tar.gz"
      sha256 "96c43947dbcb85b637a04d2a9a0f3001ef775710d514b582cc147b5a14e4f9b8"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.105/rystic_0.0.105_linux_amd64.tar.gz"
      sha256 "2be29f3972d5505af58aaa02005934eba8dbf4663f0a02a5c2029832133cf1a7"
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
