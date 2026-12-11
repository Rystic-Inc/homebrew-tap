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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.151/rystic_0.0.151_darwin_arm64.tar.gz"
      sha256 "62f39303e8143f605476013166ccf81d1688bba1f56512f5c0affc17b0fb139e"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.151/rystic_0.0.151_darwin_amd64.tar.gz"
      sha256 "c4387960afd809b003e48d107e36196ffffb2ec94e8df949b15e023c57f011ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.151/rystic_0.0.151_linux_arm64.tar.gz"
      sha256 "583fb89204800ac022f9a5e8aca420c545196ef7dfbc765cf6550047b174f8ba"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.151/rystic_0.0.151_linux_amd64.tar.gz"
      sha256 "418b0cc5b44beed2fe40569d0cd69e4552601efe2acbcbce6273a5ed39020cba"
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
