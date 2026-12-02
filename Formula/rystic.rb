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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.127/rystic_0.0.127_darwin_arm64.tar.gz"
      sha256 "5075e1920c8fc72ec30cc2c372d2d4a63bb43f7fd942cdd0016e73fd33d47860"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.127/rystic_0.0.127_darwin_amd64.tar.gz"
      sha256 "65a6fbeaeaaea74a8b20339d7ab4c82803936da5fc087adf599ed28e9b68f48d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.127/rystic_0.0.127_linux_arm64.tar.gz"
      sha256 "a0a70918e111f953e38191ed9ad04015443dfda7cb400448983971f2b8aa7c0c"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.127/rystic_0.0.127_linux_amd64.tar.gz"
      sha256 "0796658f8b3256f4fc2ac482c9e01f054e6800efbee7ba3f4028220f29bf444d"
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
