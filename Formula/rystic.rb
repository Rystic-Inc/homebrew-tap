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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.181/rystic_0.0.181_darwin_arm64.tar.gz"
      sha256 "3ff4b7035beede3d0abe4dfb1480569272f4a0b7b5c66d0dec563da0eca28cee"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.181/rystic_0.0.181_darwin_amd64.tar.gz"
      sha256 "dbac40980afb04f6a9fd02abe648dbfa538d29ba4418fb43c0a8922aaacc22b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.181/rystic_0.0.181_linux_arm64.tar.gz"
      sha256 "f4d442677dcd27f0d315b25915f84ab2ea7b4338a75da36a138fd879c117eec5"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.181/rystic_0.0.181_linux_amd64.tar.gz"
      sha256 "efc78fc94dc6cde1b18b75db67dbb3b734610733122f02c86add25a12f23b95a"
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
