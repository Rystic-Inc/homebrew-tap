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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.106/rystic_0.0.106_darwin_arm64.tar.gz"
      sha256 "3c03aabb4083a4375c3fadfa3a27dfa09d7202ba1834f1a3e827933ee480ca8f"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.106/rystic_0.0.106_darwin_amd64.tar.gz"
      sha256 "716b4bc459168de3decf1b0a7c647722e8c6013a031bb641e95bc8d95b82cc56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.106/rystic_0.0.106_linux_arm64.tar.gz"
      sha256 "87703e68c2a2c6826e8655d64185d5fce279dbce3715a6f4b8f4dfa8cd1019b2"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.106/rystic_0.0.106_linux_amd64.tar.gz"
      sha256 "4dcc6a30a8c711d3b420954b1fe81f93662de109f9215abff98a76585eaeb5ab"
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
