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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.165/rystic_0.0.165_darwin_arm64.tar.gz"
      sha256 "b8792f372cf60e9c4a639b2afe595c2ac4b5c2fb6e2c196581b9fabc9de30871"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.165/rystic_0.0.165_darwin_amd64.tar.gz"
      sha256 "b87b7ac661ecd063c756a247fd4d1c0abf9d5b61b7058bdc944aae5a92950134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.165/rystic_0.0.165_linux_arm64.tar.gz"
      sha256 "54357ae0e28db657b1e5c4b81b8cf94b7fba009f42f85d531c83fc5cac3d2726"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.165/rystic_0.0.165_linux_amd64.tar.gz"
      sha256 "6695f99ad40341305d8e78189e4393efd96bcb19b56c6a4f23d43dd448b00d4e"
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
