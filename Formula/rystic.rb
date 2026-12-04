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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.135/rystic_0.0.135_darwin_arm64.tar.gz"
      sha256 "9372ad2ed54b296ee84c76ad42c2a099dd860734ea8783a0eb1bf3a9136d3dbe"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.135/rystic_0.0.135_darwin_amd64.tar.gz"
      sha256 "64fd19e01d7c018d635171b189e63df8ad5279abc1e4b2d4e674453a6c49f5e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.135/rystic_0.0.135_linux_arm64.tar.gz"
      sha256 "f052bcc75271ef100c51d23bce79e58c19bc4ea170aea7f1fa32a20ca621c1cd"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.135/rystic_0.0.135_linux_amd64.tar.gz"
      sha256 "e865b079d9f6f9bbb892a90e2550231a973ef0c1acd3ba1fee11b19b88ca3d51"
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
