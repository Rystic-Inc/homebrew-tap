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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.113/rystic_0.0.113_darwin_arm64.tar.gz"
      sha256 "a0c264d6cc6e27f9c3b1731d0dc6393f7bb242012765ca1b9b59d312a81bc218"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.113/rystic_0.0.113_darwin_amd64.tar.gz"
      sha256 "ed19b788555a59bb24e95243b1a91d1b76d538ef1abdd7d56e1584ca9072b071"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.113/rystic_0.0.113_linux_arm64.tar.gz"
      sha256 "4a5159249e0761a7c8952f4b7c12b67bd1dae4d08ea4bb10118ba311adb54a77"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.113/rystic_0.0.113_linux_amd64.tar.gz"
      sha256 "216836120fb823097c3b37d55bb4b8a4d398faf31e8aa6b9ed0abe5535af0c51"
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
