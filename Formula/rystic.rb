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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.109/rystic_0.0.109_darwin_arm64.tar.gz"
      sha256 "7add4586a199763532dc34b28764be2c046c7f78b8c9d13118b0868efa8dbc5f"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.109/rystic_0.0.109_darwin_amd64.tar.gz"
      sha256 "d3b9522c2941c27a3b8480e8398b5be37f2d8c6ce6d1e5579bdc95dcd8378c36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.109/rystic_0.0.109_linux_arm64.tar.gz"
      sha256 "3ddd345da048f6be45bb94fc0675d16072db2754c7c6b31e29507611dc13899a"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.109/rystic_0.0.109_linux_amd64.tar.gz"
      sha256 "3ecb03748ddfce2136d9ff12a1f9084a67f4c388710b4685363fdbd6705a08fb"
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
