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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.110/rystic_0.0.110_darwin_arm64.tar.gz"
      sha256 "6f138a9f105c499ad68b4e51c98641d33ac154991592e232b3ddec07d1516fc7"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.110/rystic_0.0.110_darwin_amd64.tar.gz"
      sha256 "c9206a041e79e1602e7740a308bcc3c868686cd37794109088024782e9c0edfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.110/rystic_0.0.110_linux_arm64.tar.gz"
      sha256 "6dfadcd2a6d2322452afa9f66e6c8d58a88648494040fa99f3d1c5e9aa4e3c40"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.110/rystic_0.0.110_linux_amd64.tar.gz"
      sha256 "180ddc396f7f713b82ecc1ed729706443f583001c71bc7458169601db49ce2fc"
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
