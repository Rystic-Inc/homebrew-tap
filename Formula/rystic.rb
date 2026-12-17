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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.160/rystic_0.0.160_darwin_arm64.tar.gz"
      sha256 "4c4f8335178b838086f6ab4af709a228d3ec5883a90233591fb1cc1ef6aa7eff"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.160/rystic_0.0.160_darwin_amd64.tar.gz"
      sha256 "70b94a4ee318f35eb2176e9730e2e8dedbbba74ec011f344e56e5a1979e441fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.160/rystic_0.0.160_linux_arm64.tar.gz"
      sha256 "c5872c37337bd261c38833ce2920d274e7853701ba4611697bc6375d0197d99f"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.160/rystic_0.0.160_linux_amd64.tar.gz"
      sha256 "c3285a10bb8ce43a27128535e34691a562ec303ee5d67ab1768f9f1818ce92ff"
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
