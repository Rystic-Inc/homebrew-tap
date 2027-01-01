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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.185/rystic_0.0.185_darwin_arm64.tar.gz"
      sha256 "df27c6eff7790915f1fef54af3a5cc16c22280425a2a0ef11b66077e03acdac4"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.185/rystic_0.0.185_darwin_amd64.tar.gz"
      sha256 "d92c7f1c44f5eca9983fbd64e748a78e49546e4e51681767775033039f806795"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.185/rystic_0.0.185_linux_arm64.tar.gz"
      sha256 "a586b5274c5dd36b40fb521bf0dba80663db0c6fae48e21ca389f87e334018ce"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.185/rystic_0.0.185_linux_amd64.tar.gz"
      sha256 "1d668d2cf508d74931846a8dd484ec26bb97beb58a59cdfe8088cb2b44322e68"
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
