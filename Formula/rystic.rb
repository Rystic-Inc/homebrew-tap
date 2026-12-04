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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.138/rystic_0.0.138_darwin_arm64.tar.gz"
      sha256 "17061688401331f8207944b4674bea62d16a2037af54b535a38450da12345bf9"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.138/rystic_0.0.138_darwin_amd64.tar.gz"
      sha256 "53314d3e03323d8e7b4d514a26036811c3426b493cb4261efe0ea240e1b1e551"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.138/rystic_0.0.138_linux_arm64.tar.gz"
      sha256 "4863b25eb1574ed6240ae3af8147442943ff243c4c5ea224dcdd0e14cd127f74"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.138/rystic_0.0.138_linux_amd64.tar.gz"
      sha256 "aeb3d5248ecad6f3dba8927a33e831a39820e06c1f5266715c3254bad2ff9eee"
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
