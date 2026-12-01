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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.122/rystic_0.0.122_darwin_arm64.tar.gz"
      sha256 "711f49269e55a300d53f5a3b45fdf19f8f9bb5849d88ad63647897ecba80fbe1"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.122/rystic_0.0.122_darwin_amd64.tar.gz"
      sha256 "600260bb801e3aa77a4044598cf1c2b1e27bc062802d09e2fc14bd4eebf3793e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.122/rystic_0.0.122_linux_arm64.tar.gz"
      sha256 "f03676edb40a92c1450fbc56436b87c3f2da25af153e273a086fd625dd18a723"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.122/rystic_0.0.122_linux_amd64.tar.gz"
      sha256 "54eba5942001c20b891862b7c90d93d8bb1068b0882149895c22cd567943c9c8"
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
