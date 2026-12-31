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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.183/rystic_0.0.183_darwin_arm64.tar.gz"
      sha256 "cf65118eb9a5a3ce3f6bc5b2966093c214dee002ad0e05ed0b9e105e7aef6fb6"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.183/rystic_0.0.183_darwin_amd64.tar.gz"
      sha256 "68d33df183aaece8207cb659d7b10739d912bc55f0f3345fcdc95f1a990ede58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.183/rystic_0.0.183_linux_arm64.tar.gz"
      sha256 "9b55be24257f67927d1004ad2f478859f86d347ac6468ecbbe6dd8d0104ef32b"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.183/rystic_0.0.183_linux_amd64.tar.gz"
      sha256 "a62ff5400abfeb50b1eb378221f0fa99c4d5dfb9f2deacd78c92d99406ff2749"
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
