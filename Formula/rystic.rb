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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.126/rystic_0.0.126_darwin_arm64.tar.gz"
      sha256 "93b8360f895b4441838b749332d4990d2f03af801995d913f806e0a7b1d387ae"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.126/rystic_0.0.126_darwin_amd64.tar.gz"
      sha256 "bd83e8a7cf5a622d47f5431b52176734a295177ae55c724fd09ba423809ec0a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.126/rystic_0.0.126_linux_arm64.tar.gz"
      sha256 "34cf0f9b4f80dd21fe4f587c7a56ad24c29944865ad4912a536df909c6e8972c"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.126/rystic_0.0.126_linux_amd64.tar.gz"
      sha256 "703ebf2439a4f3240d6c949baf4662c62539915332dfb90dc1469c7d956e9b9b"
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
