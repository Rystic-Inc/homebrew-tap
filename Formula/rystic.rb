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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.131/rystic_0.0.131_darwin_arm64.tar.gz"
      sha256 "075d8d6f7b6559c40a3446792a9e03d4369d937248e84c8ce98bb4d3d52d2228"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.131/rystic_0.0.131_darwin_amd64.tar.gz"
      sha256 "758a6ef23803e84ac17afff2f66122a1df0f71814c9dcc223a2ce47c9424292b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.131/rystic_0.0.131_linux_arm64.tar.gz"
      sha256 "1ba98aec6e5727d73f732afddf15d582381248027c4fed5579586402fd0947d5"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.131/rystic_0.0.131_linux_amd64.tar.gz"
      sha256 "4cdf390d56a5dbd142c404e3fe4dde798606598268cc82ccc60a5088607e0609"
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
