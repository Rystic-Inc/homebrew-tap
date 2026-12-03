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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.134/rystic_0.0.134_darwin_arm64.tar.gz"
      sha256 "32e7a64f4a574c7381e640001de2757e8b5e2764e4d8785358064acb946f587b"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.134/rystic_0.0.134_darwin_amd64.tar.gz"
      sha256 "d96fb1c942398f65661a8f5edf21d05704a0bd09daac260db7f363b0c95a3746"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.134/rystic_0.0.134_linux_arm64.tar.gz"
      sha256 "0f757ca553ddc0e87466c5132d628c4c2076d72142d23dc67eabbd54469270fa"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.134/rystic_0.0.134_linux_amd64.tar.gz"
      sha256 "e7a3ffb2ca270b9c2392c8d753643e6789f4da2d0bcf7995fe93425a42a87c13"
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
