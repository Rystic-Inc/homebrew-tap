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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.174/rystic_0.0.174_darwin_arm64.tar.gz"
      sha256 "b9dcf986975be84c903b0663e9bca7a64477885a616853385973b67cf55f1dda"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.174/rystic_0.0.174_darwin_amd64.tar.gz"
      sha256 "4d0d7560c4e4265117147c12702f4c7871a137b2eea5faf44f2c1c6a56c29282"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.174/rystic_0.0.174_linux_arm64.tar.gz"
      sha256 "c87ed442f6e2df4963d5649cb08b20775adb7beded1f4e490c068dbb7929283e"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.174/rystic_0.0.174_linux_amd64.tar.gz"
      sha256 "124a02330b17f34c36e690df9e771f6ae5648d9efc151d906bc27782ee9440b0"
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
