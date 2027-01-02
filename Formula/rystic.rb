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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.187/rystic_0.0.187_darwin_arm64.tar.gz"
      sha256 "126216385b4dd702e8fe7b13066669ea5bc258ac015ae896a4d6cc97ec4f2598"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.187/rystic_0.0.187_darwin_amd64.tar.gz"
      sha256 "75e49139cc7542364ce0036a2f7a7b0bdfdb849fa16dfdeea3ea4a905a725ad5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.187/rystic_0.0.187_linux_arm64.tar.gz"
      sha256 "ec8a0d4c1391357fb1e54c879f7cc651be61847621a54a16ca831017eb382514"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.187/rystic_0.0.187_linux_amd64.tar.gz"
      sha256 "06acf0c8baca1a0aa4c7b4c3556f75a599fa49af252f68acc88462bf27fa4cc6"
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
