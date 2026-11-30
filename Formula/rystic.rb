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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.112/rystic_0.0.112_darwin_arm64.tar.gz"
      sha256 "eaf64be7ef1a3f98a905573f228072f5e4f76a31cc81a73c9e947d98cf6a9397"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.112/rystic_0.0.112_darwin_amd64.tar.gz"
      sha256 "5fab1a053484b2a929788e8b2daff13683dbf32a210eb2ec9fe6cfa12d4eb005"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.112/rystic_0.0.112_linux_arm64.tar.gz"
      sha256 "c8d422b24a11edbfc7abe3ff9081f7a45fdf73a224c9713aeb73a56ed418dccc"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.112/rystic_0.0.112_linux_amd64.tar.gz"
      sha256 "56c665722055dc9f714fc7f2ae44d570cdc8192b129c9f2c4afe5086d42d226b"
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
