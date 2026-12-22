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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.167/rystic_0.0.167_darwin_arm64.tar.gz"
      sha256 "21f048cd8c87c325aa357e004dd61795b69c722133b6b84bc9c486fed4aee6d0"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.167/rystic_0.0.167_darwin_amd64.tar.gz"
      sha256 "088e44eef206f1eb82d30a6bd52ad2702db759667506bb94ed2754cda7fc2d53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.167/rystic_0.0.167_linux_arm64.tar.gz"
      sha256 "1a9bc7d64766a83d3894ecac4dcc7fc34b5d7f0c45dbc6b7072dc44031dfcffb"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.167/rystic_0.0.167_linux_amd64.tar.gz"
      sha256 "551d12d98157df24d334c38728d45a4c0f796df4713d9ad27848340c9c9fb1eb"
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
