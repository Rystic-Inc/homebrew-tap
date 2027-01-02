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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.186/rystic_0.0.186_darwin_arm64.tar.gz"
      sha256 "83ebf40bd287df7b7cde3456c0430500ac0030d01df5da2bbaed8b1f05d09e91"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.186/rystic_0.0.186_darwin_amd64.tar.gz"
      sha256 "1031278533c79324c1d0d0408acc656653ba7e8178cf4de0a3bfb9cd3fbf71b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.186/rystic_0.0.186_linux_arm64.tar.gz"
      sha256 "9ab62ac99d9a08e86fa098cbe6a7cc57630d6d56aeaf397f17d1e7c2f87994f5"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.186/rystic_0.0.186_linux_amd64.tar.gz"
      sha256 "9bc17dc882cae9e99c04d5c8a7af5da2b11bc6518ad1df95db13f0acfec04ae5"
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
