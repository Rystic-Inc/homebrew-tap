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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.162/rystic_0.0.162_darwin_arm64.tar.gz"
      sha256 "c67304ab4b360f395c951113bca7fc1512478844feea7ef9f2df4d886c1cd61c"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.162/rystic_0.0.162_darwin_amd64.tar.gz"
      sha256 "393ecb868758a30d49679454ce68c2c24aba64a5ed62b92bbd5e08b6ab360ffb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.162/rystic_0.0.162_linux_arm64.tar.gz"
      sha256 "6c24af8a0e008a730c6a263cee1aee383faf9ec76970808e8ca67bc0b465f216"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.162/rystic_0.0.162_linux_amd64.tar.gz"
      sha256 "eda7d2572a32f5d071a80eca223b7f9dc482b5e5526f5e5876fb50377bb84a84"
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
