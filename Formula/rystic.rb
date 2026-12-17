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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.158/rystic_0.0.158_darwin_arm64.tar.gz"
      sha256 "12670a475816a727e449929dd888e83b70272b1dee236e6027ed308f1e35508f"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.158/rystic_0.0.158_darwin_amd64.tar.gz"
      sha256 "f788746d5c93e370ddc5208613c6c40518a84fed3962d6f7395e9581ab8c984e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.158/rystic_0.0.158_linux_arm64.tar.gz"
      sha256 "9716eff8c0e22ed3cf6c846394624799357db84bb404acb3be05c07effae12d2"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.158/rystic_0.0.158_linux_amd64.tar.gz"
      sha256 "c9404d93005a3dbb3662957e399e37c817eb63e5d328c460a1ce58635f89642d"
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
