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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.154/rystic_0.0.154_darwin_arm64.tar.gz"
      sha256 "2a399580a723674693ce1f5fa844ec3a22b7925ebac4ec0a9b7787cc0f6ebe3c"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.154/rystic_0.0.154_darwin_amd64.tar.gz"
      sha256 "f125e7b600a82e3800c156afa7715570924d5d2280ffb6d549066f82c75a5b52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.154/rystic_0.0.154_linux_arm64.tar.gz"
      sha256 "0ef752beaf7e7e6ea46d6a99d76b572cd1c88cfc035bf1ff3c2124e28285da39"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.154/rystic_0.0.154_linux_amd64.tar.gz"
      sha256 "3d5f2cc85370591b83a352a337d9d9b63dc10fc1ec8d23f20372472b87b194f8"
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
