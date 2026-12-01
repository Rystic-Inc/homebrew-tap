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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.120/rystic_0.0.120_darwin_arm64.tar.gz"
      sha256 "8f4fe7670cea68e4a7f8755bdf68560ae62287b16e38fc78bcfbe277492b8926"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.120/rystic_0.0.120_darwin_amd64.tar.gz"
      sha256 "c0315611659e3d1c57553c5bf83265da479e7ddd2654ddc2ee8499320c00930e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.120/rystic_0.0.120_linux_arm64.tar.gz"
      sha256 "cef0dfd275f6371e1dca4378da08c543f7c2ca068e2c0b5d21f21d6bd0bb3785"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.120/rystic_0.0.120_linux_amd64.tar.gz"
      sha256 "e79c69a133a8d8daa5bf06d345cba09a8c8ab3d7f96a7df03be18855c642e339"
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
