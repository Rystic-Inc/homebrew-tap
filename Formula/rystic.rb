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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.111/rystic_0.0.111_darwin_arm64.tar.gz"
      sha256 "38828b957b91ff8e1ffacfa971b6898b997d4a10cef4ad0a97457d49c1ea4975"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.111/rystic_0.0.111_darwin_amd64.tar.gz"
      sha256 "7edc6659d9c280736a20e956f032b722ba07f604bc17e9efbd6751a816fa25d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.111/rystic_0.0.111_linux_arm64.tar.gz"
      sha256 "1535be581df21fd86789a865f04389ff1f42d40efb3e8860c3281e4f6703ef1d"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.111/rystic_0.0.111_linux_amd64.tar.gz"
      sha256 "e07a25b1daeb057c7ae5b392fb9a5a34009523c33d57b2625b8510a5e90ae213"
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
