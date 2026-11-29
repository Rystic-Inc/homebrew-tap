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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.104/rystic_0.0.104_darwin_arm64.tar.gz"
      sha256 "6e1c58a49637208984b57c466d3cf0baa09873174eb935a1d76971bfc0c43041"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.104/rystic_0.0.104_darwin_amd64.tar.gz"
      sha256 "d8209d1bbbdc401f4acd8e90dc566e5cce5a80dfcea4296f4e55334c0e7e7393"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.104/rystic_0.0.104_linux_arm64.tar.gz"
      sha256 "859116d9ad9c04f7d7f2723d378455fc86e6f8f4fd19c226949b84d71ecaad80"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.104/rystic_0.0.104_linux_amd64.tar.gz"
      sha256 "5b8dded3c6034f109b9557e7ad3a063ff801a8e9148a38ea79fefc1697326f33"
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
