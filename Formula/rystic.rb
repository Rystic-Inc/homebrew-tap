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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.125/rystic_0.0.125_darwin_arm64.tar.gz"
      sha256 "3b09bf619088a69b17ea41daef767431b90889fb789e66e65992eefa588248a6"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.125/rystic_0.0.125_darwin_amd64.tar.gz"
      sha256 "3f32a60de86cd2af7de397484590a573db52ee094270fc34ead13a2ff86605e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.125/rystic_0.0.125_linux_arm64.tar.gz"
      sha256 "a1b94632bc73f14636ca0c9c43b687d6ed2902ffc4099a5cc2f7170b55e49839"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.125/rystic_0.0.125_linux_amd64.tar.gz"
      sha256 "907a3bf51fbd436e4a7185e5fb4a8fe756d954fab5e781f2db43c49a81e2c352"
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
