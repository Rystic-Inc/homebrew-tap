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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.166/rystic_0.0.166_darwin_arm64.tar.gz"
      sha256 "7f4f4d188af9ccc19a757cb8dccf5e31bb34c3ce150e8d86e527ca636ae2f421"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.166/rystic_0.0.166_darwin_amd64.tar.gz"
      sha256 "7dc7b448e299db898ecf2754ff87074eabc7185fd9ec7fc910b4c4d57973d6cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.166/rystic_0.0.166_linux_arm64.tar.gz"
      sha256 "e86d811af452539173f5bf7a1be2792e9d1d2911fc4c23649f53a4381d74de44"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.166/rystic_0.0.166_linux_amd64.tar.gz"
      sha256 "98e36fb521ccc9840974287dec2948f1f53517647ad8e72a98b60540f977daea"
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
