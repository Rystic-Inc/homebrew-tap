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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.142/rystic_0.0.142_darwin_arm64.tar.gz"
      sha256 "7b9f229c5d6dcbe8781b8b630952b02355c47b16cde035433a9d4a253edd17dd"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.142/rystic_0.0.142_darwin_amd64.tar.gz"
      sha256 "f3b2e4621f5e9655c36550d22e92c0a34accab3d64f7d0ab80eddf8d4b98c8ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.142/rystic_0.0.142_linux_arm64.tar.gz"
      sha256 "a1da76627b00bcac014164ef30e2d2ea62f3e528b3aac9485ff8a6294a177fc6"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.142/rystic_0.0.142_linux_amd64.tar.gz"
      sha256 "04ed46d2b3dbe5b8bb863a39ade5c778b7d33ab0b236931fdd9197571cc00977"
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
