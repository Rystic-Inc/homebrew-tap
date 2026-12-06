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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.141/rystic_0.0.141_darwin_arm64.tar.gz"
      sha256 "ea6b4721cf2769f00528ca6906f1e1c6d1e1b8d618125d8d93378c19215261e2"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.141/rystic_0.0.141_darwin_amd64.tar.gz"
      sha256 "11e656d93d035136c73d35fbf13f884e41f386daa05d1ce1148cf9bca807eaa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.141/rystic_0.0.141_linux_arm64.tar.gz"
      sha256 "f18100b8171000ed429fa0900b9fd93946f6f13214c0bc3c279d8da12b8985a9"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.141/rystic_0.0.141_linux_amd64.tar.gz"
      sha256 "0255ba81a48757ab3cdf8ba7ce1a832bc77895ae2c9ed9b3f58fadafa539b19f"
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
