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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.179/rystic_0.0.179_darwin_arm64.tar.gz"
      sha256 "8af190d6e3e109cfa6d8c0705631ff623c29d3e3d3b09eb295c52278392ce88f"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.179/rystic_0.0.179_darwin_amd64.tar.gz"
      sha256 "e307700ece4b05daeddf6b067845a2529290082ff46b5e63361f7544ef197a01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.179/rystic_0.0.179_linux_arm64.tar.gz"
      sha256 "7d6c2e37ca0419fcfb783139bb28e82e1f4905cf45f9f775a6f175b40391b68b"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.179/rystic_0.0.179_linux_amd64.tar.gz"
      sha256 "9fc81135e99b4770684196697ef11fe21cd9ed092bb5f5df9ad7faccbb689265"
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
