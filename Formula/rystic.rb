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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.116/rystic_0.0.116_darwin_arm64.tar.gz"
      sha256 "10da250f7fe8391a50a8642e6441c9260708c97230e6a94dbcd1904464eb5800"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.116/rystic_0.0.116_darwin_amd64.tar.gz"
      sha256 "63e9068b8d96e610d31cea8ea7639f280043f62669bb7a96b1d951a66d50d40b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.116/rystic_0.0.116_linux_arm64.tar.gz"
      sha256 "7b085f025278a7113d11d7811102efdbad3f93509c9c1ec4126ed337449ba88d"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.116/rystic_0.0.116_linux_amd64.tar.gz"
      sha256 "cd2a176a5483ead1177cacf5ce68d094f6f23dec4bfa464b387637157fb3875b"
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
