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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.184/rystic_0.0.184_darwin_arm64.tar.gz"
      sha256 "59e2e61ddc60f92daca460e98537edf3b1f808ef004d0d98cdcdeeac8a842106"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.184/rystic_0.0.184_darwin_amd64.tar.gz"
      sha256 "163e69412502b9030bcf68fd19e0ef5fcb94b7e3475c9e1503f89996694822bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.184/rystic_0.0.184_linux_arm64.tar.gz"
      sha256 "a1d62861b9c42aad12cafcd39c49f7a487c99e5938df37d781c64d4adc296be9"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.184/rystic_0.0.184_linux_amd64.tar.gz"
      sha256 "e5418b35138d65365bd25e514b6c663e63089954bc285f2dd43494122d566c93"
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
