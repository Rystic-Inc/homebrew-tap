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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.107/rystic_0.0.107_darwin_arm64.tar.gz"
      sha256 "a7cf8ef664808481f1662fbf3aea856fcd5725f23314e56f184f571f9eb1f611"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.107/rystic_0.0.107_darwin_amd64.tar.gz"
      sha256 "d7e0217e82f722eceb877a6f106623f8b023ee9f85b179ef5efc074f4fadcd32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.107/rystic_0.0.107_linux_arm64.tar.gz"
      sha256 "813bf56041289a6e5b9df70851300c8151f19fb5ba9694098620a99264e2f1d7"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.107/rystic_0.0.107_linux_amd64.tar.gz"
      sha256 "23e4eb3b91f453e3c9344d4d08482b911aa610c1d302c0c51b826d0d401bdbd4"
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
