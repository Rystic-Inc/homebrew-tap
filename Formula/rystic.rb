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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.124/rystic_0.0.124_darwin_arm64.tar.gz"
      sha256 "f3a019295991718c57014e471bfb2c48aa5523825d09e0bfda3c0a404caf2492"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.124/rystic_0.0.124_darwin_amd64.tar.gz"
      sha256 "098def1ecc501f5949a5e688ffb682a2e50f5676b5816db50e62f3bbaf787981"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.124/rystic_0.0.124_linux_arm64.tar.gz"
      sha256 "ccf1b610fda13c9542b3bcb7de7696c5d45fd585cffdcf446a011b1ee6b4bb36"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.124/rystic_0.0.124_linux_amd64.tar.gz"
      sha256 "d8ceeee5e082ee5227c853540968ed49dbb72ddc6437cf72a266c4a1ca9fa2b4"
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
