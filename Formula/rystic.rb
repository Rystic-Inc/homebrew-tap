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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.123/rystic_0.0.123_darwin_arm64.tar.gz"
      sha256 "39e644cd823473efa748ae908c619672c96068b05edc845ae7e73ad0d5dcb854"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.123/rystic_0.0.123_darwin_amd64.tar.gz"
      sha256 "f906cfe060154eeefb43bcf5850eb48e1540135b7534b1f1588bf754a9f7204f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.123/rystic_0.0.123_linux_arm64.tar.gz"
      sha256 "0b104306021d8e93dd20b83d5677ef5fe7586264906a4d007d499f6575104935"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.123/rystic_0.0.123_linux_amd64.tar.gz"
      sha256 "de80071423dd7ee298ae3ca3c3b5bebceb7fafab08fdaab069d9b4b742ef6df6"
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
